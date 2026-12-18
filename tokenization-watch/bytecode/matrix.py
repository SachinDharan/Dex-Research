"""Ask the token's own preTransferCheck(from,to,value) for every holder against four kinds of recipient, at a given block."""
import json, sys, collections
from rpc import rpc
P="0x252739487c1fa66eaeae7ced41d6358ab2a6bca9"
w=lambda x:(x[2:] if isinstance(x,str) else hex(x)[2:]).rjust(64,"0")
def call(data,blk,frm=None,to=P):
    tx={"to":to,"data":data}
    if frm: tx["from"]=frm
    return rpc("eth_call",[tx,hex(blk)])
def s(r):
    if "error" in r:
        d=r["error"].get("data","") or ""
        if d.startswith("0x08c379a0"):
            n=int(d[74:138],16); return "REVERT:"+bytes.fromhex(d[138:138+2*n]).decode()
        return "REVERT(no message)"
    return r["result"]
def pre(f,t,v,blk):
    r=call("0x1f227b43"+w(f)+w(t)+w(v),blk)
    if "error" in r: return s(r)
    b=bytes.fromhex(r["result"][2:]); code=int.from_bytes(b[:32],"big"); n=int.from_bytes(b[64:96],"big")
    return f"{code}:{b[96:96+n].decode()}"
def holders(blk):
    bal=collections.Counter()
    for l in json.load(open("token_logs.json")):
        if l["topics"][0].startswith("0xddf252ad") and l["block_number"]<=blk:
            f,t="0x"+l["topics"][1][-40:],"0x"+l["topics"][2][-40:]; v=int(l["data"],16); bal[f]-=v; bal[t]+=v
    return {a:v for a,v in bal.items() if v>0}
if __name__=="__main__":
    blk=int(sys.argv[1]); H=holders(blk); hs=sorted(H,key=lambda a:-H[a])
    REDEEM="0xf0b9925340dc4fea90ff8e27bfe7b2ad8289be9e"; STR="0x000000000000000000000000000000000000dead"
    print("block",blk,"holders",len(H),"paused",int(s(call("0xb187bd26",blk)),16))
    out=[]
    for h in hs:
        other=next(x for x in hs if x!=h and x!=REDEEM)
        row={"holder":h,"balance":H[h]/1e8,"to_other_holder("+other[:8]+")":pre(h,other,1,blk),"to_0xf0b9":pre(h,REDEEM,1,blk),"to_stranger":pre(h,STR,1,blk),
             "transfer_call_to_other":s(call("0xa9059cbb"+w(other)+w(1),blk,h))[:40],"transfer_call_to_0xf0b9":s(call("0xa9059cbb"+w(REDEEM)+w(1),blk,h))[:40]}
        out.append(row); print(json.dumps(row),flush=True)
    json.dump(out,open(f"matrix_{blk}.json","w"),indent=1)
