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
# Compile active overlays separately; applying the private media recipe is separate.
import re
ranges=[]
for name in manifest.get('active_overlays',[]):
 source=exp/'overlay'/name
 tag=source.stem
 subprocess.run([pasmo,'--bin',str(source),str(out/(tag+'.bin')),str(out/(tag+'.sym'))],check=True)
 literal=re.search(r'^\s*org\s+(\w+)',source.read_text(),re.I|re.M).group(1)
 start=int(literal[:-1],16) if literal.lower().endswith('h') else int(literal,10)
 end=start+(out/(tag+'.bin')).stat().st_size
 assert end<=0x6c00,(name,hex(end))
 for a,b,other in ranges:assert end<=a or start>=b,(name,other)
 ranges.append((start,end,name))
print('Active overlay assembly and non-overlap verified:',len(ranges))

# Graphics keeps its published 02 entry addresses; 03 holds page control.
gfxout=out/'graphics';gfxout.mkdir(exist_ok=True)
subprocess.run(['ruby',str(repo/'src/standalone/hos/build_gfx.rb'),pasmo,str(repo/'src/standalone/hos/compat')],cwd=gfxout,check=True)
for name in ['gfx02.bin','gx03.bin']:
 digest=hashlib.sha256((gfxout/name).read_bytes()).hexdigest()
 assert digest==manifest['expected_graphics_builds'][name],(name,digest)
print('Graphics source build and fixed-layout checks verified')
