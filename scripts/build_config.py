import re,sys,yaml
d=yaml.safe_load(open("/tmp/sub.yaml"))
proxies=d.get("proxies") or []
tw=[p for p in proxies if re.search(r"台|TW|Taiwan", p.get("name",""))]
if not tw:
    sys.exit("no TW node found")
order=lambda p:(0 if "Reality" in p.get("name","") else 1, 0 if "HY2" in p.get("name","") else 1)
node=sorted(tw,key=order)[0]
cfg={"mixed-port":7890,"allow-lan":False,"mode":"global","log-level":"info","proxies":[node]}
with open("/tmp/mihomo.yaml","w") as f:
    yaml.safe_dump(cfg,f,allow_unicode=True,sort_keys=False)
print("SELECTED:",node["name"],"| type:",node.get("type"),"| tw_nodes:",len(tw))
