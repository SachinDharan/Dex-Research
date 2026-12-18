"""Contract graph behind the token, from event logs: each service address, its proxy target history, libraries, verification."""
import json, hashlib, sys
import bs
from rpc import rpc
from analyze import disasm, split_meta
SV={1:"TRUST_SERVICE",4:"REGISTRY_SERVICE",8:"COMPLIANCE_SERVICE",32:"WALLET_MANAGER",64:"LOCK_MANAGER",128:"PARTITIONS_MANAGER",256:"COMPLIANCE_CONFIGURATION_SERVICE",512:"TOKEN_ISSUER",1024:"WALLET_REGISTRAR",2048:"OMNIBUS_TBE_CONTROLLER",4096:"TRANSACTION_RELAYER",8192:"TOKEN_REALLOCATOR"}
def code(a):
    c=rpc("eth_getCode",[a,"latest"])["result"]; open(f"code/{a}.hex","w").write(c); return bytes.fromhex(c[2:])
def describe(a):
    c=code(a); body,_=split_meta(c)
    libs=sorted({"0x"+arg.hex() for pc,op,arg in disasm(body) if op==0x73 and arg[:6]!=b"\0"*6 and rpc("eth_getCode",["0x"+arg.hex(),"latest"])["result"]!="0x"})
    m=bs.get(f"/smart-contracts/{a}"); ad=bs.get(f"/addresses/{a}")
    return {"address":a,"bytes":len(c),"sha256":hashlib.sha256(c).hexdigest()[:16],"verified_name":m.get("name") if m.get("is_verified") else None,
            "creator":(ad.get("creator_address_hash") or "").lower(),"creation_tx":ad.get("creation_transaction_hash"),"libraries":libs}
out={}
for l in sorted(json.load(open("token_logs.json")),key=lambda l:l["block_number"]):
    if not l["topics"][0].startswith("0x8a9dba1d"): continue
    d=l["data"][2:]; sid=int(d[:64],16); a="0x"+d[64:][-40:]
    out.setdefault(SV.get(sid,str(sid)),[]).append({"block":l["block_number"],"address":a})
for name,rows in out.items():
    for row in rows:
        a=row["address"]
        if int(a,16)==0: continue
        c=code(a); row["bytes"]=len(c)
        row["is_proxy"]=len(c)<1000 and bytes.fromhex("d4b83992") in c
        if row["is_proxy"]:
            logs=bs.pages(f"/addresses/{a}/logs")
            row["proxy_owner_now"]="0x"+rpc("eth_getStorageAt",[a,"0x0","latest"])["result"][-40:]
            row["targets"]=[]
            for g in sorted(logs,key=lambda g:g["block_number"]):
                if g["topics"][0].startswith("0xf1b1e874"):
                    row["targets"].append({"block":g["block_number"],**describe("0x"+g["data"][-40:])})
            row["log_count"]=len(logs)
        else: row.update(describe(a))
        print(name,json.dumps(row),flush=True)
json.dump(out,open("graph.json","w"),indent=1)
