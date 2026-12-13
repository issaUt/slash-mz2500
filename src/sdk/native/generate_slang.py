from pathlib import Path
import os,subprocess,re,json
H=Path(__file__).resolve().parent;W=H/'work/slang-driver';W.mkdir(parents=True,exist_ok=True)
root=H.parents[1];T=H/'MZ_GUARD.INC'
(W/'NATIVE_TRY.ASM').write_bytes(T.read_bytes());(W/'SLASH_STDIO.ASM').write_bytes((H/'SLASH_STDIO.ASM').read_bytes())
asm=os.environ.get('AILZ80ASM','AILZ80ASM')
for base in [0,4096]:
 p=W/('STD'+str(base)+'.ASM');p.write_text((H/'PROGRAM.ASM').read_text().replace('ORG BASE','ORG '+str(base)))
 subprocess.run([asm,str(p),'-f','-o',str(p.with_suffix('.bin')),'-bin','-sym'],check=True)
a=(W/'STD0.bin').read_bytes();b=(W/'STD4096.bin').read_bytes();rel=[]
for i in range(len(a)):
 if a[i]!=b[i]:
  off=i-1;assert int.from_bytes(b[off:off+2],'little')-int.from_bytes(a[off:off+2],'little')==4096;rel.append(off)
c=bytearray(a)
for off in rel:c[off:off+2]=(int.from_bytes(c[off:off+2],'little')+4096).to_bytes(2,'little')
assert c==b
assert len(a)==int.from_bytes(a[14:16],'little'),'assembler omitted reserved trailing work'
image=bytearray(a)+b''.join(x.to_bytes(2,'little') for x in rel);image[6:8]=len(image).to_bytes(2,'little');image[16:18]=len(rel).to_bytes(2,'little')
sy={n:int(v,16) for v,n in re.findall(r'^([0-9A-F]+) (\w+)$',(W/'STD0.SYM').read_text(encoding='utf-8-sig'),re.M)}
parts=['// Original SLANG 0.4: automatic lifecycle / STDOUT / STDERR.',f'ARRAY BYTE STD_DRIVER[{len(image)-1}]={{']
for i in range(0,len(image),16):parts.append(','.join(f'${v:02X}' for v in image[i:i+16])+(',' if i+16<len(image) else ''))
parts+=['};',f'STDOUT(C) {{ ^HL=C; CALL(STD_DRIVER+{sy["STD_OUT_ENTRY"]}); }}',f'STDERR(C) {{ ^HL=C; CALL(STD_DRIVER+{sy["STD_ERR_ENTRY"]}); }}',f'STDERR_ON() {{ ^HL=1; CALL(STD_DRIVER+{sy["STD_MODE_ENTRY"]}); }}',f'STDERR_OFF() {{ ^HL=0; CALL(STD_DRIVER+{sy["STD_MODE_ENTRY"]}); }}']
lang=root/'languages/slang'
if not lang.is_dir():lang=root/'apps/slang-original'
out=lang/'iocs/lib/STDIO.SL';out.write_text('\n'.join(parts)+'\n',encoding='ascii');(W/'STDIO.bin').write_bytes(image)
print('PASS native STDIO',len(image),'bytes',len(rel),'relocations')
