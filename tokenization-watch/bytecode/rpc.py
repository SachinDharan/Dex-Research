import json, urllib.request, urllib.error, time
URL = "https://mainnet.gateway.tenderly.co"
def rpc(method, params, url=URL):
    for i in range(8):
        try:
            req = urllib.request.Request(url, json.dumps({"jsonrpc":"2.0","id":1,"method":method,"params":params}).encode(),
                {"Content-Type":"application/json","User-Agent":"research-client"})
            time.sleep(0.12)
            return json.load(urllib.request.urlopen(req, timeout=60))
        except urllib.error.HTTPError as e:
            err = e; time.sleep(20 if e.code == 429 else 2*(i+1))
        except Exception as e:
            err = e; time.sleep(2*(i+1))
    raise err
