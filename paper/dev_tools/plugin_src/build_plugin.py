import os, glob, shutil, zipfile, subprocess

ROOT = r"E:\MC\HMCL\MineTide-Server"
JAVAC = r"E:\MC\java\zulu22\bin\javac.exe"
JAVAP = r"E:\MC\java\zulu22\bin\javap.exe"

ORIG_JAR = os.path.join(ROOT, "backups", "orig_v1.1.1", "plugins", "MineTideShop.jar")
TARGET_JAR = os.path.join(ROOT, "plugins", "MineTideShop.jar")
SRC_DIR = os.path.join(ROOT, "dev_tools", "plugin_src")
OUT_CLASSES = os.path.join(SRC_DIR, "classes")

if os.path.exists(OUT_CLASSES):
    shutil.rmtree(OUT_CLASSES)
os.makedirs(OUT_CLASSES, exist_ok=True)

# Build classpath from orig MineTideShop.jar + Paper 1.21.4 patched jar + libraries
cp_entries = [
    ORIG_JAR,
    os.path.join(ROOT, "versions", "1.21.4", "paper-1.21.4.jar"),
]
cp_entries.extend(glob.glob(os.path.join(ROOT, "libraries", "**", "*.jar"), recursive=True))

cp_file = os.path.join(SRC_DIR, "classpath.arg")
with open(cp_file, "w", encoding="utf-8") as f:
    # Quote paths for javac @argfile
    cp_str = ";".join(cp_entries).replace("\\", "/")
    f.write(f'-cp "{cp_str}"\n')

java_files = sorted(glob.glob(os.path.join(SRC_DIR, "net", "minetide", "shop", "*.java")))
print("Compiling Java files:", [os.path.basename(j) for j in java_files])

cmd = [
    JAVAC,
    "--release", "21",
    "-encoding", "UTF-8",
    f"@{cp_file}",
    "-d", OUT_CLASSES,
] + java_files

proc = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
print("javac exit_code:", proc.returncode)
if proc.stdout:
    print("STDOUT:\n", proc.stdout)
if proc.stderr:
    print("STDERR:\n", proc.stderr)
if proc.returncode != 0:
    raise SystemExit(proc.returncode)

compiled_rel = {}
for root, _, files in os.walk(OUT_CLASSES):
    for fn in sorted(files):
        if fn.endswith(".class"):
            fp = os.path.join(root, fn)
            rel = os.path.relpath(fp, OUT_CLASSES).replace("\\", "/")
            compiled_rel[rel] = fp
print("Compiled classes:", list(compiled_rel.keys()))

# Repackage clean MineTideShop.jar from ORIG_JAR, replacing modified class families
replaced_prefixes = ("net/minetide/shop/AnvilInteraction", "net/minetide/shop/EditorPersistence", "net/minetide/shop/WavePhysics", "net/minetide/shop/WaveSteps")
tmp_jar = os.path.join(SRC_DIR, "MineTideShop.rebuilt.jar")

with zipfile.ZipFile(ORIG_JAR, "r") as zin, zipfile.ZipFile(tmp_jar, "w", compression=zipfile.ZIP_DEFLATED) as zout:
    kept = 0
    for item in zin.infolist():
        if any(item.filename.startswith(p) and (item.filename[len(p):] in (".class",) or item.filename[len(p):].startswith("$")) for p in replaced_prefixes):
            print("  Dropping old entry:", item.filename)
            continue
        zout.writestr(item, zin.read(item.filename))
        kept += 1
    for rel, fp in compiled_rel.items():
        with open(fp, "rb") as cf:
            zout.writestr(rel, cf.read())
        print("  Injected new entry:", rel)

shutil.copy2(tmp_jar, TARGET_JAR)
print(f"Updated {TARGET_JAR} ({os.path.getsize(TARGET_JAR)} bytes, kept={kept}, injected={len(compiled_rel)})")

# Verify classfile major version (must be 65 = Java 21) and key constants
for cls in ["net.minetide.shop.AnvilInteraction", "net.minetide.shop.EditorPersistence", "net.minetide.shop.WavePhysics", "net.minetide.shop.WaveSteps"]:
    v = subprocess.check_output([JAVAP, "-v", "-cp", TARGET_JAR, cls], text=True, encoding="utf-8", errors="replace")
    maj = [l.strip() for l in v.splitlines() if "major version" in l]
    print(f"  Verify {cls}: {maj}")
