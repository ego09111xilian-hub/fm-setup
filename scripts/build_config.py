import re,sys,yaml
d=yaml.safe_load(open("/tmp/sub.yaml"))
proxies=d.get("proxies") or []
tw=[p for p in proxies if re.search(r"台|TW|Taiwan", p.get("name",""))]
if not tw: sys.exit("no TW node")
order=lambda p:(0 if "Reality" in p.get("name","") else 1, 0 if "HY2" in p.get("name","") else 1)
node=sorted(tw,key=order)[0]
cfg={"mixed-port":7890,"allow-lan":False,"mode":"rule","log-level":"debug",
     "external-controller":"127.0.0.1:9090","proxies":[node],
     "rules":["MATCH,"+node["name"]]}
yaml.safe_dump(cfg,open("/tmp/mihomo.yaml","w"),allow_unicode=True,sort_keys=False)
print("SELECTED:",node["name"],"| type:",node.get("type"))
print("FIELDS:",sorted(node.keys()))
for k in ("port","servername","network","tls","flow","udp","sni"):
    if k in node: print("  %s=%s" % (k,node[k]))
if node.get("server"): print("  server=%s**" % str(node["server"])[:8])
