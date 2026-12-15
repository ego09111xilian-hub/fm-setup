import json,urllib.request,urllib.parse
B="http://127.0.0.1:9090"
out=[]
def log(*a):
    s=" ".join(str(x) for x in a); print(s); out.append(s)
def get(p):
    with urllib.request.urlopen(B+p,timeout=8) as r: return json.load(r)
try:
    g=get("/proxies/GLOBAL")
    log("GLOBAL now=",g.get("now"))
    log("GLOBAL all=",g.get("all"))
except Exception as e:
    log("controller unavailable:",e)
proxies=get("/proxies").get("proxies",{})
for k,v in proxies.items():
    if v.get("type") not in ("Selector","Direct","Reject","Compatible","Fallback","URLTest","LoadBalance"):
        log("NODE:",k,"| type:",v.get("type"),"| udp:",v.get("udp"))
now=g.get("now")
if now:
    for url in ("http://www.gstatic.com","https://ipinfo.io"):
        try:
            r=get("/proxies/%s/delay?timeout=8000&url=%s"%(urllib.parse.quote(now),urllib.parse.quote(url)))
            log("DELAY",url,"->",r)
        except Exception as e:
            log("DELAY fail",url,type(e).__name__,str(e)[:80])
open("/tmp/probe.txt","w").write("\n".join(out))
