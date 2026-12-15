"""Build a mod zip: python tools/build.py <mod-name>"""
import json
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main():
    names = sorted(p.parent.name for p in ROOT.glob("mods/*/mod.json"))
    if len(sys.argv) != 2 or sys.argv[1] not in names:
        sys.exit("Usage: python tools/build.py <mod-name>\nMods: " + ", ".join(names))
    slug = sys.argv[1]
    mod = ROOT / "mods" / slug
    package = mod / "package"
    version = json.loads((mod / "mod.json").read_text(encoding="utf-8"))["version"]

    # Every option needs its mod files, which git does not store when they are .pak
    for ini in package.rglob("modinfo.ini"):
        if not any(p.suffix in (".pak", ".lua") or "natives" in p.parts for p in ini.parent.rglob("*")):
            sys.exit(f"No mod files next to {ini.relative_to(ROOT)}. Copy them from the release zip first.")

    out = ROOT / "dist" / f"{slug}-v{version}.zip"
    out.parent.mkdir(exist_ok=True)
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
        for path in sorted(package.rglob("*")):
            if path.is_file():
                z.write(path, path.relative_to(package).as_posix())
    print(out)


main()
