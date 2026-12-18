"""Blockscout keyless API: paged lists for an address."""
import json, urllib.request, urllib.error, urllib.parse, time
B="https://eth.blockscout.com/api/v2"
def get(path, params=None):
    u=B+path+("?"+urllib.parse.urlencode(params) if params else "")
    for i in range(5):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u,headers={"User-Agent":"research-client"}),timeout=60))
        except urllib.error.HTTPError as e:
            if e.code==404: return {}
            err=e; time.sleep(2*(i+1))
        except Exception as e: err=e; time.sleep(2*(i+1))
    raise err
def pages(path, maxpages=200):
    items=[]; p=None
    for _ in range(maxpages):
        d=get(path,p); items+=d.get("items",[]); p=d.get("next_page_params")
        if not p: break
    return items
