#!/usr/bin/env bash
# repack.sh — official Regions Unexplored (MIT) with Lithostitched (MIT) embedded via NeoForge jar-in-jar, so the pack
# needs no separate Lithostitched file (owner's "no dependencies" rule, 2026-10-24). The RU classes/resources are
# unmodified; only META-INF/jarjar/{lithostitched jar, metadata.json} and META-INF/licenses/ are added.
set -euo pipefail
cd "$(dirname "$0")"
RU=regions-unexplored-0.7.0+beta4-neoforge-26.1.jar
LS=lithostitched-1.8.1-neoforge-26.1.jar
OUT=regions-unexplored-0.7.0+beta4-neoforge-26.1+fleet.1.jar
python3 - "$RU" "$LS" "$OUT" <<'PY'
import sys, zipfile, json
ru, ls, out = sys.argv[1:4]
def zi(n):
    i = zipfile.ZipInfo(n, date_time=(1980, 2, 1, 0, 0, 0)); i.compress_type = zipfile.ZIP_DEFLATED; i.external_attr = 0o644 << 16; return i
with zipfile.ZipFile(ru) as src, zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as dst:
    meta = json.loads(src.read("META-INF/jarjar/metadata.json"))
    for item in src.infolist():
        if item.filename != "META-INF/jarjar/metadata.json":
            dst.writestr(item, src.read(item.filename))
    path = "META-INF/jarjar/" + ls
    meta["jars"].append({"identifier": {"group": "maven.modrinth", "artifact": "lithostitched"},
                         "version": {"range": "[1.8.0,)", "artifactVersion": ls.split("lithostitched-")[1][:-4]},
                         "path": path, "isObfuscated": False})
    dst.writestr(zi("META-INF/jarjar/metadata.json"), json.dumps(meta, indent=2))
    dst.writestr(zi(path), open(ls, "rb").read())
    dst.writestr(zi("META-INF/licenses/lithostitched-LICENSE.txt"), open("LITHOSTITCHED-LICENSE.txt", "rb").read())
print("wrote", out)
PY
sha256sum "$OUT"
