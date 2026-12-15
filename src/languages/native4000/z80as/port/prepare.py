"""Keep upstream untouched; flatten HiTech sections for the native assembler."""
from pathlib import Path
import re,subprocess
h=Path(__file__).resolve().parent
src=h.parents[1]/'third_party/Z80AS/SOURCES'
names=['atof','z80as1','z80as2','z80as3','z80as4','z80as5','alloc','eval','listing','macros','symbols']
sections={'text':[],'data':[]}
shared=(src/'zsm.inc').read_text(encoding='ascii')
constants=set(re.findall(r'^(\w+)\s+equ\b',shared,re.I|re.M))
for name in names:
 text=(src/(name+'.as')).read_text(encoding='ascii')
 if name=='z80as1':
  text=text.replace('ld\t(80H),hl','ld\t(N_SUCCESS),hl')
 if name=='z80as4':
  old='        ld      (PC),hl\n        ld      a,(PASSNO)'
  assert text.count(old)==1
  text=text.replace(old,'        ld      (PC),hl\n        call    N_ORG\n        ld      a,(PASSNO)')
 lines=text.splitlines()
 globals=set()
 for line in lines:
  m=re.match(r'\s*global\s+([^;]+)',line,re.I)
  if m:globals.update(x.strip() for x in m[1].split(','))
 labels=set(re.findall(r'^([\w$?]+)(?::|\s+equ\b)',text,re.I|re.M))
 local=labels-globals-constants
 numbers={}
 for i,line in enumerate(lines):
  m=re.match(r'^(\d+):',line)
  if m:numbers.setdefault(m[1],[]).append(i)
 section='text'
 active=[]
 for i,line in enumerate(lines):
  cm=re.match(r'\s*COND\s+(.*?)(?:;.*)?$',line,re.I)
  if cm:
   expression=cm[1].strip().upper()
   assert expression in ['DEBUG','1-DEBUG','NOOBJ','LNGERR','1-LNGERR'],expression
   active.append(expression.startswith('1-'));continue
  if re.match(r'\s*ENDC\b',line,re.I):active.pop();continue
  if not all(active):continue
  if re.match(r'\s*(global\b|\*include\b)',line,re.I):continue
  m=re.match(r'\s*psect\s+(\w+)',line,re.I)
  if m:section=m[1].lower();continue
  parts=re.split(r"('(?:[^']|'')*'|\"[^\"]*\"|;.*)",line)
  for j in range(0,len(parts),2):
   chunk=parts[j]
   def numeric(m):
    if m[1] not in numbers:return m[0]
    options=[v for v in numbers[m[1]] if (v>i if m[2].lower()=='f' else v<=i)]
    return f'{name}_N{min(options) if m[2].lower()=="f" else max(options)}'
   chunk=re.sub(r'(?<![\w])([0-9]+)([fb])\b',numeric,chunk,flags=re.I)
   chunk=re.sub(r'^(\d+):',f'{name}_N{i}:',chunk)
   chunk=re.sub(r'[A-Za-z_$][\w$?]*',lambda m: (name+'__'+m[0].replace('$','DOLLAR_').replace('?','_Q')+'_'+m[0].encode().hex()) if m[0] in local else m[0],chunk)
   chunk=re.sub(r'\bEQUNAME\b','K_EQUNAME',chunk,flags=re.I)
   chunk=re.sub(r'\bVALID\b','G_VALID',chunk)
   for old,new in [('.not.','~'),('.or.','|'),('.and.','&'),('.xor.','^')]:chunk=chunk.replace(old,new)
   chunk=chunk.replace('$MEMRY','MEMORY_BEGIN')
   chunk=re.sub(r'\bdefm\b','DB',chunk,flags=re.I)
   chunk=re.sub(r'\bCOND\b','IF',chunk,flags=re.I)
   chunk=re.sub(r'\bENDC\b','ENDIF',chunk,flags=re.I)
   parts[j]=chunk
  line=''.join(parts)
  # AIL multi-character strings use double quotes.
  line=re.sub(r"'((?:[^']|'')*)'",lambda m: str(ord(m[1])) if len(m[1])==1 else '"'+m[1].replace("''","'").replace('\\','\\\\').replace('"','\\"')+'"',line)
  sections[section].append(line)
iocs=(h/'examples/MZIOCS.INC').read_text(encoding='ascii')
# One macro definition source; adapt declaration order for the host assembler.
iocs=re.sub(r'^\s*MACRO\s+(\w+)\s+(.*)$',r'\1 MACRO \2',iocs,flags=re.M)
out=['ORG 4000H','JP N_ENTRY',iocs,shared.replace('EQUNAME','K_EQUNAME')]+sections['text']+sections['data']+[(h/'NATIVE.ASM').read_text(encoding='utf-8'),'MEMORY_BEGIN EQU $+16']
b=h/'work/build';b.mkdir(parents=True,exist_ok=True)
(b/'Z80AS.ASM').write_bytes(('\n'.join(out)+'\n').encode())
commit=(subprocess.check_output(['git','-C',str(src.parent),'rev-parse','HEAD'],text=True).strip()
        if (src.parent/'.git').exists() else (src.parent/'UPSTREAM_COMMIT').read_text(encoding='ascii').strip())
(h/'UPSTREAM_COMMIT').write_text(commit+'\n',encoding='ascii')
