"""Create a new four-partition Enhanced SASI disk. No existing image is modified."""
import argparse,struct,hashlib
from pathlib import Path
ROOT=Path(__file__).resolve().parent
N=65280
def entry(kind,name,length,r,addr=0,flags=0):
    return struct.pack('<B17sHHHH4xH',kind,name.encode('ascii').ljust(17,b'\r'),flags,length,addr,addr,r)
def volume(h,unit,mod=None,high=False):
    hd=unit.startswith('HD')
    cs,total=(64,1020) if hd else (2,1280)
    boot=unit=='HD1'
    first=3 if boot else 1 if hd else 12
    def write(r,b):
        h[r*256:r*256+len(b)]=b
    def put(d,i,*args):
        h[d*256+32*i:d*256+32*i+32]=entry(*args)
    if boot:
        h[:13]=b'\x01IPLPROslash\r'
        for p,v in [(20,40960),(24,8192),(30,32)]:struct.pack_into('<H',h,p,v)
        h[32:38]=bytes([14,2,3,4,6,255])
        h[48:55]=bytes([0x34,14,0x36,0x37,4,5,6])
        if not (8<len(mod)<=8192 and mod[3:8]==b'FS06\x01'):raise ValueError('bad FS06')
        write(32,(ROOT/'boot.bin').read_bytes())
        write(64,(ROOT/'SLASH.obj').read_bytes())
        write(160,mod)
    h[96:108]=b'SL4LAB01'+unit.encode().ljust(4,b':')
    for i in range(64):put(16,i,128 if not i else 0,'',0,0)
    used=0
    def add(d,i,kind,name,data):
        nonlocal used
        r=(first+used)*cs
        put(d,i,kind,name,len(data),r,24576 if kind==1 else 0)
        write(r,data)
        used+=(len(data)+cs*256-1)//(cs*256)
    if boot:
        add(16,1,1,'slashkrn',(ROOT/'SLASHKRN.obj').read_bytes())
        put(16,2,15,'bin',2048,256,0,128)
        for i,(name,r) in enumerate([('bin',256),('.',256),('..',16)]):
            put(256,i,15 if i else 128,name,2048,r,0,129)
        used+=1
        add(16,3,3,'SLASH.RC',b'set PATH=HD1:bin/\rset PROMPT="$P> "\r')
        for i,n in enumerate(('ls','cat','mkdir','cp','mv','rm','rmdir','emconf','emstat','format','drvfile','attr','algoinst','algo'),3):
            add(256,i,1,n,(ROOT/'caller'/(n+'.obj')).read_bytes())
        add(16,4,3,'sample',b'hello slash\r')
        if used!=18:raise ValueError('unexpected protected layout')
    else:
        add(16,1,3,'label',unit.encode()+b' volume\r')
    count=total-first-1 if high else used
    struct.pack_into('<BBHH',h,3840,0 if hd else 1,first,first+count,total)
    h[3846:4095]=((1<<count)-1).to_bytes(249,'little')
    h[4095]=cs-1
def build(mod,high=False):
    d=bytearray(64*1024*1024)
    d[768:784]=b'EHSASI 20220510\0'
    for i in range(4):
        p=33+i*N
        o=784+i*16
        d[o:o+8]=bytes([129 if not i else i+1,255,0,1,0])+p.to_bytes(3,'big')
        volume(memoryview(d)[p*256:(p+N)*256],'HD%d'%(i+1),mod,high and i==3)
    return d
if __name__=='__main__':
    a=argparse.ArgumentParser()
    a.add_argument('output',type=Path)
    a.add_argument('--module',type=Path,default=ROOT/'fs.bin')
    a.add_argument('--profile',choices=('standard','buffer','disk'),default='standard')
    opt=a.parse_args()
    data=build(opt.module.read_bytes())
    if opt.profile!='standard':
        cmd={'buffer':b'emconf --1m --disk=640k','disk':b'emconf --1m --disk=1m'}[opt.profile]
        rc=b'set PATH=HD1:bin/\r'+cmd+b'\r'
        h=memoryview(data)[33*256:]
        h[4192:4224]=entry(3,'SLASH.RC',len(rc),320)
        h[320*256:321*256]=rc.ljust(256,b'\0')
    with opt.output.open('xb') as f:f.write(data)
    print(hashlib.sha256(data).hexdigest(),opt.output)

