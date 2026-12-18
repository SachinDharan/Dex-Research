"""Static facts from runtime bytecode: metadata, selectors, argument types, mutability, strings, event topics."""
import json, sys, re, urllib.request, os
import evmole
def disasm(code):
    i=0; out=[]
    while i<len(code):
        op=code[i]
        if 0x60<=op<=0x7f:
            n=op-0x5f; out.append((i,op,code[i+1:i+1+n])); i+=1+n
        else: out.append((i,op,b"")); i+=1
    return out
def split_meta(code):
    n=int.from_bytes(code[-2:],"big")
    if n+2<len(code) and code[-2-n] in (0xa1,0xa2,0xa3): return code[:-2-n], code[-2-n:-2]
    return code, b""
CACHE="sigcache.json"; cache=json.load(open(CACHE)) if os.path.exists(CACHE) else {}
def lookup(kind, hexes):
    need=[h for h in hexes if kind+h not in cache]
    for k in range(0,len(need),40):
        part=need[k:k+40]
        u=f"https://api.4byte.sourcify.dev/signature-database/v1/lookup?{kind}="+",".join(part)+"&filter=false"
        d=json.load(urllib.request.urlopen(urllib.request.Request(u,headers={"User-Agent":"research-client"}),timeout=40))
        for h in part: cache[kind+h]=[x["name"] for x in (d["result"][kind].get(h) or [])]
    json.dump(cache,open(CACHE,"w"))
    return {h:cache[kind+h] for h in hexes}
def analyze(path):
    code=bytes.fromhex(open(path).read().strip()[2:])
    body,meta=split_meta(code)
    info=evmole.contract_info(code,selectors=True,arguments=True,state_mutability=True,storage=True)
    fns=[{"selector":"0x"+f.selector,"offset":f.bytecode_offset,"args":f.arguments,"mut":f.state_mutability} for f in info.functions]
    names=lookup("function",[f["selector"] for f in fns])
    for f in fns: f["names"]=names[f["selector"]]
    ops=disasm(body)
    strings=[]; topics=[]
    for pc,op,arg in ops:
        if len(arg)>=4:
            s=arg.rstrip(b"\0")
            if len(s)>=4 and all(32<=c<127 for c in s): strings.append((pc,s.decode()))
        if op==0x7f and arg.count(0)<6 and arg[:12]!=b"\0"*12 and arg!=b"\xff"*32: topics.append((pc,"0x"+arg.hex()))
    # revert strings stored as data after code (codecopy) are rare in 0.5; long strings are split across PUSH32 words
    tn=lookup("event",sorted({t for _,t in topics}))
    storage=[{"slot":r.slot[-4:],"offset":r.offset,"type":r.type,"reads":r.reads,"writes":r.writes} for r in (info.storage or [])]
    return {"bytes":len(code),"meta":meta.hex(),"functions":fns,"strings":strings,"topics":[(pc,t,tn[t]) for pc,t in topics],"storage":storage}
if __name__=="__main__":
    for p in sys.argv[1:]:
        r=analyze(p); json.dump(r,open(p.replace(".hex",".analysis.json"),"w"),indent=1)
        print(p,r["bytes"],"bytes;",len(r["functions"]),"functions;",len(r["strings"]),"string pushes;",len(r["topics"]),"32-byte constants;",len(r["storage"]),"storage records")
