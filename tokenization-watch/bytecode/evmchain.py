"""Minimal JSON-RPC client for a second chain (public nodes)."""
import json, time, urllib.request
URLS={"bsc":"https://bsc-dataseed.bnbchain.org","hyperevm":"https://rpc.hyperliquid.xyz/evm","robinhood":"https://rpc.mainnet.chain.robinhood.com"}
def rpc(chain, method, params):
    for i in range(6):
        try:
            req=urllib.request.Request(URLS[chain],data=json.dumps({"jsonrpc":"2.0","id":1,"method":method,"params":params}).encode(),headers={"Content-Type":"application/json","User-Agent":"research-client"})
            r=json.load(urllib.request.urlopen(req,timeout=30)); time.sleep(0.1); return r
        except Exception as e:
            err=str(e); time.sleep(3+3*i)
    return {"error":err}
