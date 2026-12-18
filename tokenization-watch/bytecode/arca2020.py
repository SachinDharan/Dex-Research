"""The 2020 ArCoin contract (ARCA, TokenSoft ERC-1404): holder-to-holder check and who-can-call-what at a past block."""
import json, os, sys, collections
from rpc import rpc
from probe import enc, sim, sel
A="0x62a6738d887f47e297676fab05b902709b106c64"; IMPL="0x43c3983778ec88f0c383134e812c0c58a819add0"
blk=int(sys.argv[1]) if len(sys.argv)>1 else 12000000
if not os.path.exists("arca_logs.json"):
    import bs
    json.dump(bs.pages(f"/addresses/{A}/logs"),open("arca_logs.json","w")); json.dump(bs.pages(f"/addresses/{A}/transactions"),open("arca_txs.json","w"))
logs=sorted(json.load(open("arca_logs.json")),key=lambda l:(l["block_number"],l["index"]))
bal=collections.Counter(); wl=set()
for l in logs:
    if l["block_number"]>blk: continue
    if l["topics"][0].startswith("0xddf252ad"):
        f,t="0x"+l["topics"][1][-40:],"0x"+l["topics"][2][-40:]; v=int(l["data"],16); bal[f]-=v; bal[t]+=v
    if l["topics"][0].startswith("0xca6d1e88"): wl.add("0x"+l["topics"][1][-40:])
H=sorted([a for a,v in bal.items() if v>0],key=lambda a:-bal[a])
def view(sig,args):
    r=rpc("eth_call",[{"to":A,"data":enc(sig,args)},hex(blk)]); return r.get("result","ERR")
def restr(f,t,v):
    c=int(view("detectTransferRestriction(address,address,uint256)",[f,t,v]),16)
    m=bytes.fromhex(view("messageForTransferRestriction(uint8)",[c])[2:]); n=int.from_bytes(m[32:64],"big")
    return f"{c}: {m[64:64+n].decode()}"
print("block",blk,"holders",len(H),"whitelisted so far",len(wl),"supply",sum(bal[a] for a in H)/1e18)
STR="0x000000000000000000000000000000000000dead"; out=[]
for i,h in enumerate(H):
    o=H[(i+1)%len(H)]
    row={"holder":h,"balance":bal[h]/1e18,"check_to_next_holder":restr(h,o,1),"transfer_to_next_holder":sim(h,A,enc("transfer(address,uint256)",[o,1]),blk),"check_to_unlisted":restr(h,STR,1)}
    out.append(row); print(json.dumps(row),flush=True)
OWNER="0x1bc9a8e1fc5d8823ea63b9aba82d63f2ecf2998f"; MINT="0xa5b7be834c8ca2f4faf7d0731c400e23765bf579"; WLR="0xe4dc667f92b9d110a307b265bf8afacdd0fd3c8c"; X="0x1111111111111111111111111111111111111111"
CALLERS={"stranger":STR,"holder":H[0],"whitelister":WLR,"minter and burner":MINT,"owner":OWNER}
for c,a in CALLERS.items(): print(c,a,{r:int(view(r+"(address)",[a]),16) for r in("isOwner","isMinter","isBurner","isWhitelister","isPauser","isRevoker")})
PROBES=[("transfer(address,uint256)",[H[1],1]),("approve(address,uint256)",[X,1]),("mint(address,uint256)",[H[0],1]),("burn(address,uint256)",[H[0],1]),("revoke(address,uint256)",[H[0],1]),("pause()",[]),
 ("addToWhitelist(address,uint8)",[X,1]),("removeFromWhitelist(address)",[H[0]]),("updateOutboundWhitelistEnabled(uint8,uint8,bool)",[1,1,False]),("updateWhitelistEnabled(bool)",[False]),
 ("addOwner(address)",[X]),("addMinter(address)",[X]),("addRevoker(address)",[X]),("updateCodeAddress(address)",[X])]
rows=[]
for sig,args in PROBES:
    row={"function":sig}
    for c,a in CALLERS.items(): row[c]=sim(a,A,enc(sig,args),blk)
    rows.append(row); print(json.dumps(row),flush=True)
json.dump({"block":blk,"holders":out,"probes":rows},open(f"arca2020_{blk}.json","w"),indent=1)
