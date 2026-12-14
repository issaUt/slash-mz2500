"""Generate a new bootable Enhanced SASI HDD or 2DD D88 for standalone slash."""
import argparse
import hashlib
from pathlib import Path
import struct

ROOT = Path(__file__).resolve().parent
N = 65280
UNITS = ('HD1','HD2','HD3','HD4','FD1')
COMMANDS = 'ls cat mkdir cp mv rm rmdir emconf emstat format drvfile attr algoinst algo'.split()

def entry(kind,name,length,r,addr=0,flags=0):
    return struct.pack('<B17sHHHH4xH',kind,name.encode('ascii').ljust(17,b'\r'),flags,length,addr,addr,r)

def configure(data,tag,value):
    if data.count(tag)!=1:
        raise ValueError('Expected one configuration marker '+repr(tag))
    pos=data.index(tag)+len(tag)
    return data[:pos]+value+data[pos+len(value):]

def volume(h,unit,mod=None,high=False,profile='standard'):
    hd=unit.startswith('HD')
    cs,total=(64,1020) if hd else (2,1280)
    boot=mod is not None
    prefix=unit.encode()+b':'
    first=(3 if boot else 1) if hd else 12
    start=32 if hd else 24
    used=0 if hd or not boot else 160//cs

    def write(r,data):
        if r*256+len(data)>len(h):
            raise ValueError('volume overflow')
        h[r*256:r*256+len(data)]=data

    def put(d,i,*args):
        off=d*256+32*i
        h[off:off+32]=entry(*args)

    def add(d,i,kind,name,data):
        nonlocal used
        r=(first+used)*cs
        put(d,i,kind,name,len(data),r,24576 if kind==1 else 0)
        write(r,data)
        used+=(len(data)+cs*256-1)//(cs*256)

    h[96:108]=b'SL4LAB01'+prefix
    for i in range(64):
        put(16,i,128 if not i else 0,'',0,0)
    if boot:
        h[:13]=b'\x01IPLPROslash\r'
        for p,v in [(20,40960),(24,8192),(30,start)]:
            struct.pack_into('<H',h,p,v)
        h[32:38]=bytes([14,2,3,4,6,255])
        h[48:55]=bytes([0x34,14,0x36,0x37,4,5,6])
        if len(mod)>8192 or mod[3:8]!=b'FS06\x01':
            raise ValueError('bad FS06')
        for r,name,limit in [(start,'boot.bin',8192),(start+32,'SLASH.obj',24576)]:
            payload=(ROOT/name).read_bytes()
            if not 0<len(payload)<=limit:
                raise ValueError(name)
            write(r,payload)
        add(16,1,1,'slashkrn',(ROOT/'SLASHKRN.obj').read_bytes())
        directory=(first+used)*cs
        put(16,2,15,'bin',2048,directory,0,128)
        for i,(name,r) in enumerate([('bin',directory),('.',directory),('..',16)]):
            put(directory,i,15 if i else 128,name,2048,r,0,129)
        used+=(8+cs-1)//cs
        rc=b'set PATH='+prefix+b'bin/\rset PROMPT="$P> "\r'
        if profile!='standard':
            rc+=b'emconf --1m --disk='+{'buffer':b'640k','disk':b'1m'}[profile]+b'\r'
        add(16,3,3,'SLASH.RC',rc)
        for i,name in enumerate(COMMANDS,3):
            obj=(ROOT/'caller'/(name+'.obj')).read_bytes()
            if name in ('algo','algoinst'):
                obj=configure(obj,b'DEV2',prefix)
            add(directory,i,1,name,obj)
        add(16,4,3,'sample',b'hello slash\r')
        struct.pack_into('<H',h,110,used)
        write(start+128,configure(mod,b'SYS2',prefix+struct.pack('<H',used)))
    else:
        add(16,1,3,'label',unit.encode()+b' volume\r')
    count=total-first-1 if high and not boot else used
    if count>total-first:
        raise ValueError('allocation overflow')
    struct.pack_into('<BBHH',h,3840,0 if hd else 1,first,first+count,total)
    h[3846:4095]=((1<<count)-1).to_bytes(249,'little')
    h[4095]=cs-1

def d88(h):
    # The MZ logical side order is reversed. D88 sector payloads are inverted.
    disk=bytearray(688)
    disk[:5]=b'slash'
    disk[27]=16
    for t in range(160):
        struct.pack_into('<I',disk,32+t*4,len(disk))
        for j in range(16):
            disk+=struct.pack('<4BH8xH',t//2,t%2,j+1,1,16,256)
            off=((t^1)*16+j)*256
            disk+=bytes(v^255 for v in h[off:off+256])
    struct.pack_into('<I',disk,28,len(disk))
    return disk

def build(mod,high=False,boot='HD1',profile='standard'):
    if boot not in UNITS:
        raise ValueError(boot)
    if boot=='FD1':
        h=bytearray(655360)
        volume(h,boot,mod,profile=profile)
        return d88(h)
    d=bytearray(64*1024*1024)
    d[768:784]=b'EHSASI 20220510\0'
    for i in range(4):
        p=33+i*N
        o=784+i*16
        unit='HD%d'%(i+1)
        active=unit==boot
        d[o:o+8]=bytes([(128 if active else 0)+i+1,255,0,1,0])+p.to_bytes(3,'big')
        volume(memoryview(d)[p*256:(p+N)*256],unit,mod if active else None,high and i==3,profile)
    return d

if __name__=='__main__':
    a=argparse.ArgumentParser()
    a.add_argument('output',type=Path)
    a.add_argument('--module',type=Path,default=ROOT/'fs.bin')
    a.add_argument('--boot',type=lambda s:s.upper().removesuffix(':'),choices=UNITS,default='HD1')
    a.add_argument('--profile',choices=('standard','buffer','disk'),default='standard')
    opt=a.parse_args()
    data=build(opt.module.read_bytes(),boot=opt.boot,profile=opt.profile)
    with opt.output.open('xb') as f:
        f.write(data)
    print(hashlib.sha256(data).hexdigest(),opt.output)
