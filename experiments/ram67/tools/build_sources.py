from pathlib import Path
import hashlib,json,os,shutil,subprocess,tempfile
exp=Path(__file__).resolve().parents[1]
repo=exp.parents[1]
manifest=json.loads((exp/'SOURCE-MANIFEST.json').read_text())
pasmo=os.getenv('PASMO') or shutil.which('pasmo') or str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo')
out=repo/'.build/ram67-source-check';out.mkdir(parents=True,exist_ok=True)
subprocess.run([pasmo,'--bin','-I',str(repo/'src/sdk/native'),str(exp/'base/module.asm'),str(out/'module.bin'),str(out/'module.sym')],check=True)
with tempfile.TemporaryDirectory(prefix='sio-',dir=out) as tmp:
 tmp=Path(tmp)
 for p in (exp/'sio').iterdir():
  if p.suffix.lower() in ('.asm','.inc'):shutil.copyfile(p,tmp/p.name)
 subprocess.run([pasmo,'--bin','irqalias.asm','irqalias.bin'],cwd=tmp,check=True)
 subprocess.run([pasmo,'--bin','layout.asm','layout.bin','layout.sym'],cwd=tmp,check=True)
 shutil.copyfile(tmp/'layout.bin',out/'sio.bin');shutil.copyfile(tmp/'layout.sym',out/'sio.sym')
for name in ['module.bin','sio.bin']:
 digest=hashlib.sha256((out/name).read_bytes()).hexdigest()
 assert digest==manifest['expected_builds'][name],(name,digest,manifest['expected_builds'][name])
 print(name,digest,'MATCH')
code=(out/'sio.bin').read_bytes()
assert len(code)==8192 and not any(code[0x800:0x16cb]) and not any(code[0x1800:0x1a00])
print('PDD code and runtime-work reservations verified')
