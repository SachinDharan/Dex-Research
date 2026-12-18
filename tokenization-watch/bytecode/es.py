"""Minimal client for Etherscan's keyless read-only endpoint (JSON-RPC over HTTP)."""
import json, urllib.request, time
M="https://mcp-keyless.etherscan.io/mcp"; SID=None; _id=0
def _post(body, sid=None):
    h={"content-type":"application/json","accept":"application/json, text/event-stream","user-agent":"research-client"}
    if sid: h["mcp-session-id"]=sid
    r=urllib.request.urlopen(urllib.request.Request(M,json.dumps(body).encode(),h),timeout=90)
    t=r.read().decode(); out=None
    for line in t.splitlines():
        if line.startswith("data:"): out=json.loads(line[5:])
    if out is None and t.strip().startswith("{"): out=json.loads(t)
    return out, r.headers.get("mcp-session-id")
def init():
    global SID
    _,SID=_post({"jsonrpc":"2.0","id":0,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"research-client","version":"1.0"}}})
    try: _post({"jsonrpc":"2.0","method":"notifications/initialized"},SID)
    except Exception: pass
def req(method, params=None):
    global _id
    if not SID: init()
    _id+=1
    for i in range(4):
        try: return _post({"jsonrpc":"2.0","id":_id,"method":method,"params":params or {}},SID)[0]
        except Exception as e: err=e; time.sleep(3*(i+1))
    raise err
def call(tool, **args):
    r=req("tools/call",{"name":tool,"arguments":args})
    if "error" in r: return r
    c=r["result"].get("content",[])
    txt="".join(x.get("text","") for x in c)
    try: return json.loads(txt)
    except Exception: return txt
if __name__=="__main__":
    for t in req("tools/list")["result"]["tools"]:
        print(t["name"],"|",t.get("description","")[:150].replace("\n"," "),"|",json.dumps(t["inputSchema"].get("properties",{}))[:300])

def logs_all(**a):
    """Every log for a filter: pages of 1000 until a short page."""
    out=[]; page=1
    while True:
        for i in range(8):
            r=call("get_logs",page=page,offset=1000,**a)
            if "rate limit" in json.dumps(r).lower(): time.sleep(4+2*i); continue
            break
        res=r.get("result") if isinstance(r,dict) else None
        if not isinstance(res,list): break
        out+=res
        if len(res)<1000: break
        page+=1; time.sleep(1.2)
    return out
