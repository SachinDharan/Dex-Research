"""Who can call what: simulate each state-changing function from five kinds of caller with eth_call. Nothing is sent to the chain."""
import json, sys
from rpc import rpc
from Crypto.Hash import keccak
sel=lambda k:"0x"+keccak.new(digest_bits=256,data=k.encode()).hexdigest()[:8]
def enc(sig,args):
    types=sig[sig.index("(")+1:-1].split(",") if not sig.endswith("()") else []
    head=[];tail=b""
    for t,a in zip(types,args):
        if t=="string":
            b=a.encode(); head.append(None); tail_item=len(b).to_bytes(32,"big")+b.ljust(32*((len(b)+31)//32),b"\0")
            head[-1]=("dyn",tail_item)
        elif t=="address": head.append(int(a,16).to_bytes(32,"big"))
        else: head.append(int(a).to_bytes(32,"big"))
    out=b"";off=32*len(head)
    for h in head:
        if isinstance(h,tuple): out+=off.to_bytes(32,"big"); tail+=h[1]; off+=len(h[1])
        else: out+=h
    return sel(sig)+(out+tail).hex()
def sim(frm,to,data,blk):
    r=rpc("eth_call",[{"from":frm,"to":to,"data":data},hex(blk) if isinstance(blk,int) else blk])
    if "error" in r:
        d=r["error"].get("data","") or ""
        if d.startswith("0x08c379a0"):
            n=int(d[74:138],16); return "revert: "+bytes.fromhex(d[138:138+2*n]).decode()
        return "revert (no message)"
    return "ok"
T="0x252739487c1fa66eaeae7ced41d6358ab2a6bca9"; LM="0x2f46ca57660b506a72b2827a73690cc93832bd08"; REG="0xe13754c2b015fb78547c5c5272e5da058458eecc"; TRUST="0x55650d436b06f1ee2453ed9ea51d44b4098b794f"; WM="0x2ad8de90835e76764fee3047df644681d7835d6c"; CC="0xf2cb6c8bba799969c5ee037eb02537456b9782d6"
H1="0x2e6ca61bd7383da53efa3a64621e121c6fea74e0"; H2="0x9d247dd0186978d9d4e20857581d9ab8d8c4776d"; X="0x1111111111111111111111111111111111111111"; IW="0x9ba5f69bc1043c6f248de922816ce81d35b7d003"
INV="91f39287245f43d2b0de2589c4728b97"
CALLERS={"stranger":"0x000000000000000000000000000000000000dead","holder":H1,"exchange role":"0x78369464017033f6b3c366636546a4acfd4cf8d2","issuer role":"0xcdc0c1d26ede82be71cd84e9fe75343d6665ddbb","master role / owner":"0xb053389939e0631133fc4aefd34b485ca5ff2b65"}
PROBES=[("token",T,"transfer(address,uint256)",[H2,1]),("token",T,"approve(address,uint256)",[X,1]),("token",T,"transferFrom(address,address,uint256)",[H1,H2,1]),
 ("token",T,"issueTokens(address,uint256)",[H1,1]),("token",T,"burn(address,uint256,string)",[H1,1,"t"]),("token",T,"seize(address,address,uint256,string)",[H1,IW,1,"t"]),
 ("token",T,"pause()",[]),("token",T,"setDSService(uint256,address)",[8,X]),("token",T,"setCap(uint256)",[10**18]),("token",T,"transferOwnership(address)",[X]),
 ("token proxy",T,"setTarget(address)",[X]),("token proxy",T,"setOwner(address)",[X]),
 ("lock manager",LM,"lockInvestor(string)",["9c2a"]),("lock manager",LM,"unlockInvestor(string)",[INV]),("lock manager",LM,"addManualLockRecord(address,uint256,string,uint256)",[H1,1,"t",4102444800]),
 ("registry",REG,"registerInvestor(string,string)",["probe-id","probe"]),("registry",REG,"addWallet(address,string)",[X,INV]),("registry",REG,"removeWallet(address,string)",[H1,INV]),
 ("trust service",TRUST,"setRole(address,uint8)",[X,2]),("trust service",TRUST,"removeRole(address)",["0xcdc0c1d26ede82be71cd84e9fe75343d6665ddbb"]),
 ("wallet manager",WM,"addPlatformWallet(address)",[X]),("compliance settings",CC,"setUSLockPeriod(uint256)",[0])]
if __name__=="__main__":
    blk=int(sys.argv[1]); rows=[]
    if len(sys.argv)>3:
        # use holders that existed at this block
        PROBES=[(a,b,c,[sys.argv[2] if x==H1 else sys.argv[3] if x==H2 else x for x in d]) for a,b,c,d in PROBES]
        CALLERS["holder"]=sys.argv[2]
    for where,to,sig,args in PROBES:
        row={"contract":where,"function":sig}
        for cn,ca in CALLERS.items(): row[cn]=sim(ca,to,enc(sig,args),blk)
        rows.append(row); print(json.dumps(row),flush=True)
    json.dump(rows,open(f"probe_{blk}.json","w"),indent=1)
