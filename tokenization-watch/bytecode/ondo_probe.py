"""Ondo tokenized stock (NVDAon): can any wallet hold and send it, and who can call each privileged function."""
import json, sys
from rpc import rpc
from probe import enc, sim, sel
from Crypto.Hash import keccak
k=lambda s:"0x"+keccak.new(digest_bits=256,data=s.encode()).hexdigest()
T="0x2d1f7226bd1f780af6b9a49dcc0ae00e8df4bdee"; PM="0xfd48112e448417ca79305a518c4186df4b0a200a"; B="0x985462c9aa4d6c3ad59ae6e1e9c0c11347ed1598"
BL="0xd8c8174691d936e2c80114ec449037b13421b0a8"; SL="0x40c57923924b5c5c5455c48d93317139addac8fb"; C="0x156f73fc73197555e950743cb2b23f411c751002"; VIEW="0x54a8757c2fef8649830b158a8c19d3a670e80318"
blk=sys.argv[1] if len(sys.argv)>1 else "latest"
def own(a): return "0x"+rpc("eth_call",[{"to":a,"data":"0x8da5cb5b"},blk])["result"][-40:]
HOLDER="0x3cd7caa5109d1634b5ea7dc9d469314439981a69"; FRESH="0x00000000000000000000000000000000c0ffee01"; X="0x1111111111111111111111111111111111111111"
CALLERS={"stranger":FRESH,"holder":HOLDER,"minter contract":"0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c","pause multisig":"0x2e55b738f5969eea10fb67e326bee5e2fa15a2cc","blocklist owner":own(BL),"compliance configurer":"0x5ae21c99fc5f1584d8cb09a298cffd92b5d178ef","token admin (timelock)":"0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"}
print({n:a for n,a in CALLERS.items()}, "sanctions owner",own(SL),"view owner",own(VIEW))
def raw(sig_sel,words): return sig_sel+"".join(w[2:].rjust(64,"0") if isinstance(w,str) else hex(w)[2:].rjust(64,"0") for w in words)
PROBES=[("token","transfer to a wallet never seen before",T,enc("transfer(address,uint256)",[FRESH,1])),("token","approve",T,enc("approve(address,uint256)",[X,1])),
 ("token","mint",T,enc("mint(address,uint256)",[HOLDER,1])),("token","burn from a holder",T,enc("burn(address,uint256)",[HOLDER,1])),
 ("token","grant the burner role",T,raw(sel("grantRole(bytes32,address)"),[k("BURNER_ROLE"),X])),("token","swap the compliance contract",T,enc("setCompliance(address)",[X])),
 ("pause manager","pause this token",PM,enc("pauseToken(address)",[T])),("pause manager","pause all tokens",PM,enc("pauseAllTokens()",[])),
 ("blocklist","block a wallet",BL,raw(sel("addToBlocklist(address[])"),[32,1,HOLDER])),
 ("compliance","replace the blocklist",C,enc("setBlocklist(address,address)",["0x428ecb70e90d1527a5f5e177789f51747b883f34",X])),
 ("beacon","replace the code of every token",B,enc("upgradeTo(address)",["0xebbcb2cee51c2fee4062c9c1270dcb98b0b22250"]))]
rows=[]
for where,what,to,data in PROBES:
    row={"contract":where,"action":what}
    for n,a in CALLERS.items(): row[n]=sim(a,to,data,blk)
    rows.append(row); print(json.dumps(row),flush=True)
json.dump(rows,open("ondo_probe.json","w"),indent=1)
