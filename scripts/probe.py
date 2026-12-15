import json,urllib.request,urllib.parse
B="http://127.0.0.1:9090"
def get(p):
    with urllib.request.urlopen(B+p,timeout=8) as r: return json.load(r)
try:
    g=get("/proxies/GLOBAL")
    print("GLOBAL now=",g.get("now"),"| all=",g.get("all"))
except Exception as e:
    print("controller unavailable:",e); raise SystemExit
proxies=get("/proxies").get("proxies",{})
for k,v in proxies.items():
    if v.get("type") not in ("Selector","Direct","Reject","Compatible","Fallback","URLTest","LoadBalance"):
        print("NODE:",k,"| type:",v.get("type"),"| udp:",v.get("udp"))
now=g.get("now")
if now:
    try:
        r=get("/proxies/%s/delay?timeout=8000&url=%s" % (urllib.parse.quote(now), urllib.parse.quote("http://www.gstatic.com")))
        print("DELAY:",now,"->",r)
    except Exception as e:
        print("DELAY failed:",e)
