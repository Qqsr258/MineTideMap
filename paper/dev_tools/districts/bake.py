"""Offline migration from the six-map shared arena. Requires numpy and nbtlib."""
import sys,re,io,zlib,struct,json,shutil
from pathlib import Path
import numpy as np
import nbtlib as n
C,S,I,B=n.Compound,n.String,n.Int,n.Byte
src,out=map(Path,sys.argv[1:3])
maps='classic shaft fungus reactor cryolab collider'.split()
def funcs(root):
    return {p.name:p/'function' for p in (root/'datapacks').glob('*/data/*') if (p/'function').exists()}
ns=funcs(src)
dest=out/'minetide-templates'
dest.mkdir(parents=True,exist_ok=True)
def terrain(name):
    file=dest/(('frozen' if name=='shaft' else name)+'.nbt')
    if name in maps[:3]:
        shutil.copyfile(src/'minetide-templates'/file.name,file)
        return n.load(file)
    arena=ns['mtgame']/'maps'/name/'arena'
    a=np.zeros((80,128,128),np.int32)
    pal={'minecraft:air':0}
    for f in sorted((arena/'part').glob('*.mcfunction'),key=lambda f:int(f.stem))+([arena/'outfit.mcfunction'] if name=='reactor' else []):
        for line in f.read_text('utf8').splitlines():
            if not line or line.startswith(('#','function ')):continue
            cmd,*args,block=line.split()
            assert cmd in ('fill','setblock'),line
            x,y,z,X,Y,Z=map(int,args if cmd=='fill' else args*2)
            assert 32<=y<=Y<=111 and 0<=x<=X<128 and 0<=z<=Z<128,line
            a[y-32:Y-31,z:Z+1,x:X+1]=pal.setdefault(block,len(pal))
    palette=n.List[C]()
    for state in pal:
        key,_,props=state.partition('[')
        block=C(Name=S(key))
        if props:block['Properties']=C({k:S(v) for k,v in (t.split('=') for t in props[:-1].split(','))})
        palette.append(block)
    sections=n.List[C]([C(states=n.IntArray(a[y:y+16,z:z+16,x:x+16].flatten()),block_entities=C()) for z in range(0,128,16) for x in range(0,128,16) for y in range(0,80,16)])
    sections.append(C(states=n.IntArray([0]*6),block_entities=C()))
    t=n.File(dict(format=I(1),palette=palette,sections=sections))
    t.save(file,gzipped=True)
    return t
def region(name,t):
    wide=name=='fungus'
    size,depth,lo=(10,4,4) if wide else (8,5,2)
    data=bytearray(8192)
    air=next(i for i,p in enumerate(t['palette']) if p['Name']=='minecraft:air')
    for z in range(size):
        for x in range(size):
            sections=n.List[C]()
            entities=n.List[C]()
            for y in range(-4,20):
                arr=np.full(4096,air,np.int32)
                if lo<=y<lo+depth:
                    tile=t['sections'][(z*size+x)*depth+y-lo]
                    arr=np.asarray(tile['states'],np.int32)
                    for idx,nbt in tile['block_entities'].items():
                        k=int(idx)
                        entities.append(C({**nbt,'x':I(x*16+k%16),'y':I(y*16+k//256),'z':I(z*16+(k//16)%16)}))
                elif not wide and (x,y,z)==(1,7,6):
                    arr[182:188]=t['sections'][320]['states']
                lut,inv=np.unique(arr,return_inverse=True)
                states=C(palette=n.List[C]([t['palette'][int(i)] for i in lut]))
                if len(lut)>1:
                    bits=max(4,(len(lut)-1).bit_length())
                    step=64//bits
                    inv=np.pad(inv.ravel(),(0,-4096%step)).astype(np.int64).reshape(-1,step)
                    states['data']=n.LongArray(np.bitwise_or.reduce(inv<<(np.arange(step,dtype=np.int64)*bits),axis=1))
                sections.append(C(Y=B(y),block_states=states,biomes=C(palette=n.List[S]([S('minecraft:the_void')]))))
            chunk=n.File(dict(DataVersion=I(4189),xPos=I(x),zPos=I(z),yPos=I(-4),Status=S('minecraft:full'),sections=sections,block_entities=entities,isLightOn=B(0),structures=C(starts=C(),References=C()),block_ticks=n.List[C](),fluid_ticks=n.List[C](),InhabitedTime=n.Long(0),LastUpdate=n.Long(0)))
            buf=io.BytesIO();chunk.write(buf)
            raw=zlib.compress(buf.getvalue(),4)
            record=struct.pack('>IB',len(raw)+1,2)+raw
            count=(len(record)+4095)//4096
            struct.pack_into('>I',data,(x+32*z)*4,len(data)//4096*256+count)
            data.extend(record.ljust(count*4096,b'\0'))
    path=out.parent/'regions'/('MineTide_mtarena_'+name)/'dimensions'/'mtarena'/name/'region'
    path.mkdir(parents=True,exist_ok=True)
    (path/'r.0.0.mca').write_bytes(data)
def field(name):
    table=n.File({f'field_{k}':C() for k in ('policy','columns','pool','exits')})
    def arr(s):return n.IntArray(np.fromstring(s,dtype=np.int32,sep=','))
    def run(path):
        other=[]
        for line in (ns['mttide']/(path+'.mcfunction')).read_text('utf8').splitlines():
            if line.startswith('function mttide:maps/'+name+'/field/'):
                run(line.split(':')[1]); continue
            if line.startswith('data remove storage mttide:field_'):continue
            if not line.startswith('data modify storage mttide:field_'):
                other.append(line);continue
            op,value=line.split(' value ',1)
            key,k,mode=op.split(':')[1].split()
            group=table[key]
            if k=='_reset':continue
            if key=='field_columns':
                cols=group.setdefault(k,C())
                for col,ys in re.findall(r'(\w+):\{([^}]+)\}',value):
                    cols.setdefault(col,C()).update({a:I(b) for a,b in re.findall(r'(\w+):(-?\d+)',ys)})
                continue
            if '.' in k:
                head,k=k.split('.');group=group.setdefault(head,C())
            if value.startswith('[I;'):group[k]=arr(value[3:-1])
            elif value.startswith('['):group[k]=n.List[n.IntArray]([arr(v) for v in re.findall(r'\[I;([^\]]*)\]',value)])
            elif key=='field_pool':group[k]=C({p:arr(v) for p,v in re.findall(r'(\w+):\[I;([^\]]*)\]',value)})
            else:group[k]=n.parse_nbt(value)
        target=funcs(out)['mttide']/(path+'.mcfunction')
        target.write_text('\n'.join(other)+'\n','utf8')
    run('maps/'+name+'/field/load')
    table.save(dest/f'field-{name}.nbt',gzipped=True)
    print(name,[len(v) for v in table.values()],len(table['field_columns']['current']),flush=True)
if __name__=='__main__':
    for name in sys.argv[3:] or maps:
        region(name,terrain(name))
        if name!='fungus':field(name)
