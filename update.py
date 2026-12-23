# Points the formula at the newest LimitRelay release.
import hashlib, json, re, urllib.request
def get(url): return urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "tap"}), timeout=60).read()
v = json.loads(get("https://api.github.com/repos/wasiaxis/limitrelay/releases/latest"))["tag_name"].lstrip("v")
assert re.fullmatch(r"\d+\.\d+\.\d+", v)
url = f"https://github.com/wasiaxis/limitrelay/archive/refs/tags/v{v}.tar.gz"
sha = hashlib.sha256(get(url)).hexdigest()
p = "Formula/limitrelay.rb"
s = open(p).read()
s = re.sub(r'url ".*"', f'url "{url}"', s)
s = re.sub(r'sha256 ".*"', f'sha256 "{sha}"', s)
open(p, "w").write(s)
