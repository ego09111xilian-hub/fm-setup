import json,sys
d=json.load(sys.stdin)
c=[a["browser_download_url"] for a in d.get("assets",[])
   if "darwin-arm64" in a["name"] and a["name"].endswith(".gz")]
print(c[0] if c else "")
