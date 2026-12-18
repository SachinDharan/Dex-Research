"""Ondo token on a second chain: structure, role holders, lists, pause setup."""
import json, sys
from evmchain import rpc
from probe import enc, sel
from Crypto.Hash import keccak
k=lambda s:"0x"+keccak.new(digest_bits=256,data=s.encode()).hexdigest()
Z="0x"+"00"*32
def run(ch,T):
    out={}
    def p(*a): print(*a,flush=True)
    c=lambda to,sig,args=[]: rpc(ch,"eth_call",[{"to":to,"data":enc(sig,args)},"latest"]).get("result") or "ERR"
    raw=lambda to,data: rpc(ch,"eth_call",[{"to":to,"data":data},"latest"]).get("result") or "ERR"
    code=lambda a: rpc(ch,"eth_getCode",[a,"latest"]).get("result","0x")
    ad=lambda r: "0x"+r[-40:] if r not in("ERR","0x") else None
    def mem(cn,role):
        r=raw(cn,sel("getRoleMemberCount(bytes32)")+role[2:])
        if r in("ERR","0x"): return []
        return ["0x"+raw(cn,sel("getRoleMember(bytes32,uint256)")+role[2:]+hex(i)[2:].rjust(64,"0"))[-40:] for i in range(int(r,16))]
    def who(a):
        if not a: return "?"
        cd=code(a)
        if cd=="0x": return a+" [account, no code]"
        o=c(a,"getOwners()")
        if o not in("ERR","0x") and len(o)>130: return f"{a} [Safe {int(c(a,'getThreshold()'),16)} of {int(o[66:130],16)}]"
        md=c(a,"getMinDelay()")
        if md not in("ERR","0x"): return f"{a} [timelock, delay {int(md,16)} s]"
        return f"{a} [contract {len(cd)//2-1} B]"
    p("==",ch,T,"code bytes",len(code(T))//2-1)
    b="0x"+rpc(ch,"eth_getStorageAt",[T,"0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50","latest"])["result"][-40:]
    impl=ad(c(b,"implementation()")); ic=code(impl)
    eth=open("code/0xebbcb2cee51c2fee4062c9c1270dcb98b0b22250.hex").read().strip()
    nd=sum(1 for x,y in zip(ic,eth) if x!=y)
    p(" beacon",b,"owner",who(ad(c(b,"owner()"))),"impl",impl,len(ic)//2-1,"B; differing hex chars vs Ethereum GMToken:",nd if len(ic)==len(eth) else "length differs")
    p(" supply",int(c(T,"totalSupply()"),16)/1e18)
    for r in ("MINTER_ROLE","BURNER_ROLE","CONFIGURER_ROLE"): p(" ",r,[who(m) for m in mem(T,k(r))])
    p("  admin",[who(m) for m in mem(T,Z)])
    comp=ad(c(T,"compliance()")); pm=ad(c(T,"tokenPauseManager()"))
    p(" compliance view",comp,"owner",who(ad(c(comp,"owner()"))))
    inner=ad(c(comp,"compliance()")); gid=ad(c(comp,"gmIdentifier()"))
    bl=ad(c(inner,"rwaTokenToBlocklist(address)",[gid])); sl=ad(c(inner,"rwaTokenToSanctionsList(address)",[gid]))
    p(" compliance",inner,"| blocklist",bl,"owner",who(ad(c(bl,"owner()"))) if bl and int(bl,16) else "-")
    p(" sanctions list",sl,"owner",who(ad(c(sl,"owner()"))) if sl and int(sl,16) else "none set")
    p(" compliance admin",[who(m) for m in mem(inner,Z)],"master configurer",[who(m) for m in mem(inner,k("MASTER_CONFIGURER_ROLE"))])
    p(" pause manager",pm,"paused now",c(pm,"isTokenPaused(address)",[T])[-1:],"| pause",[who(m) for m in mem(pm,k("PAUSE_TOKEN_ROLE"))],"unpause",[who(m) for m in mem(pm,k("UNPAUSE_TOKEN_ROLE"))],"admin",[who(m) for m in mem(pm,Z)])
    for nm,a in (("beacon owner timelock",ad(c(b,"owner()"))),):
        for r in ("PROPOSER_ROLE","EXECUTOR_ROLE","CANCELLER_ROLE"):
            # timelock is not enumerable; test the known kinds of holder later
            pass
    FR="0x00000000000000000000000000000000c0ffee01"
    r=rpc(ch,"eth_call",[{"from":FR,"to":T,"data":enc("transfer(address,uint256)",["0x1111111111111111111111111111111111111111",0])},"latest"]); p(" unknown wallet sends 0 units to another unknown wallet:", "ok" if r.get("result") else r.get("error"))
if __name__=="__main__": run(sys.argv[1],sys.argv[2])
