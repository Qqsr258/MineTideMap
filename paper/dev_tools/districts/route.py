"""Move shared gameplay entry points into the active mine. Run after bake.py."""
from bake import *
dst=funcs(out)
def file(tree,path):
    ns,key=path.split(':')
    return tree[ns]/(key+'.mcfunction')
def read(path):return file(ns,path).read_text('utf8')
def put(path,text):
    f=file(dst,path)
    f.parent.mkdir(exist_ok=True,parents=True)
    f.write_text(text.rstrip()+'\n','utf8')
def route(fn,score='active'):
    return '\n'.join(f'execute if score #{score} mt.maps matches {i} in mtarena:{name} run return run function {fn}' for i,name in enumerate(maps,1))
dims=out/'datapacks/minetide_maps/data/mtarena/dimension'
dims.mkdir(exist_ok=True,parents=True)
for name in maps:
    (dims/(name+'.json')).write_text(json.dumps(dict(type='minecraft:overworld',generator=dict(type='minecraft:flat',settings=dict(biome='minecraft:the_void',features=False,lakes=False,structure_overrides=[],layers=[dict(block='minecraft:bedrock',height=1)])))),'utf8')
def here(s):
    return s.replace('dimension minecraft:overworld','predicate mtgame:arena').replace(' in minecraft:overworld ',' ').replace('execute run ','')
for key in ['mtgame','mtnpc','mttide','mtgate','mtroller','mtguard','mtach','mtengine']:
    for f in ns[key].parent.rglob('*.json'):
        raw=f.read_text('utf8')
        if 'minecraft:overworld' not in raw or 'lobby' in f.parts:continue
        if key in ('mtach','mtengine'):raw=raw.replace('minecraft:overworld','mtarena:shaft')
        else:raw=re.sub(r'"dimension"\s*:\s*"minecraft:overworld"\s*,?', '',raw).replace(',}', '}')
        json.loads(raw)
        (dst[key].parent/f.relative_to(ns[key].parent)).write_text(raw,'utf8')
    for f in ns[key].rglob('*.mcfunction'):
        rel=f.relative_to(ns[key]).with_suffix('').as_posix()
        if '/arena/part/' in rel or '/field/' in rel and rel.endswith(('/load','/southeast','/steps')):continue
        raw=f.read_text('utf8')
        if 'minecraft:overworld' not in raw:continue
        if rel.startswith('maps/'):
            if '/lobby/' in rel and not rel.endswith(('/editor_exit','/view')):continue
            name=rel.split('/')[1]
            raw=raw.replace('minecraft:overworld','mtarena:'+name)
            if rel.endswith('lobby/editor_exit') and name in maps[3:]:
                spawn=read('mtgame:maps/'+name+'/kit/teleport').splitlines()[0].split('run tp @s ')[1]
                xyz=' '.join(str(int(float(t))) for t in spawn.split()[:3])
                raw=raw.split('execute in mtarena:')[0]+f'execute in mtarena:{name} run tp @s {spawn}\nexecute in mtarena:{name} run spawnpoint @s {xyz}'
        elif key=='mtgame':
            if rel.startswith('editor/tp_'):
                for i,name in enumerate(maps,1):raw=raw.replace(f'matches {i} in minecraft:overworld',f'matches {i} in mtarena:{name}')
            elif rel in ('arena/clear_arrows','marker/clear_loose'):raw=here(raw)
            else:continue
        elif key=='mtach' and 'vanilla' in rel:raw=raw.replace('minecraft:overworld','mtarena:shaft')
        elif key=='mtguard':raw=raw.replace('minecraft:overworld','mtarena:shaft')
        else:raw=here(raw)
        put(key+':'+rel,raw)
(dst['mtgame'].parent/'predicate/arena.json').write_text(json.dumps({'condition':'minecraft:any_of','terms':[{'condition':'minecraft:all_of','terms':[dict(condition='minecraft:location_check',predicate={'dimension':'mtarena:'+name}),dict(condition='minecraft:value_check',value=dict(type='minecraft:score',target=dict(type='minecraft:fixed',name='#active'),score='mt.maps'),range=i)]} for i,name in enumerate(maps,1)]}),'utf8')
for key in ('mtnpc','mtgate','mtroller','mttide'):
    path=key+':tick'
    put(key+':arena_tick',here(read(path)))
    put(path,'execute unless score #phase mtg.match matches 1 run return 0\n'+route(key+':arena_tick'))
for path in ('mtgame:match/active','mtgame:ore/collect','mtgame:sidebar/tick','mtgame:match/clear_round','mtgame:arena/clear_arrows','mtnpc:screen/radar/refresh','mtgame:ore/restore_pending','mttide:admin/reset'):
    put(path+'_local',here(read(path)))
    put(path,route(path+'_local'))
put('mtgame:load',read('mtgame:load').replace('execute in minecraft:overworld run function mtgame:containers/load',''))
put('mtgame:lobby/view',read('mtgame:lobby/view').replace('return run function mtgame:maps/classic/lobby/view','\n'.join(f'execute if score #active mt.maps matches {i} run return run function mtgame:maps/{name}/lobby/view' for i,name in enumerate(maps,1) if i not in (2,3))))
for mode in ('start','practice'):
    path='mtgame:match/'+mode
    put(path,read(path).split('function hub:depart')[0]+'''function mtengine:request
title @a[tag=mtg.member] actionbar {"translate":"minetide.text.fa19e85259e3","fallback":"正在准备矿井","color":"aqua"}''')
put('mtgame:arena/prepare','''scoreboard players set #phase mtg.match 3
scoreboard players set #departed mtg.match 0
scoreboard players set #clean mt.edit 0
scoreboard players set #part mtg.match 0
execute if score #op mtg.match matches 2 run function mttide:admin/reset''')
put('mtgame:arena/release','scoreboard players set #held mtg.match 0')
put('mtgame:match/tick',read('mtgame:match/tick').replace('function mtgame:ore/collect','execute if score #phase mtg.match matches 1 run function mtgame:ore/collect').replace('run function mtgame:match/countdown','if score #departed mtg.match matches 1 run function mtgame:match/countdown'))
put('mtgame:arena/work','''execute if score #build mt.maps matches 1..6 run return run function mtengine:build_tick
execute if score #op mtg.match matches 1 unless score #departed mtg.match matches 1 run return 0
execute if score #op mtg.match matches 1 if score #countdown mtg.match matches 1.. run return 0
execute if score #op mtg.match matches 2 unless score #clean mt.edit matches 1 run return 0
'''+route('mtgame:arena/ready'))
put('mtgame:arena/ready','''execute if score #op mtg.match matches 1 run return run function mtgame:match/begin
execute if score #op mtg.match matches 2 run return run function mtgame:arena/finish''')
put('mtengine:request',read('mtengine:request')+'\nscoreboard players set #ready mt.edit 0')
put('mtengine:build_tick','''execute if score #ready mt.edit matches -1 run return run function mtengine:failed
execute unless score #ready mt.edit matches 1 run return 0
'''+route('mtengine:commit','build'))
put('mtengine:failed','''scoreboard players set #build mt.maps 0
function mtgame:match/cancel_start
tellraw @a {"text":"矿井加载失败 / Mine preparation failed","color":"red"}''')
put('mtengine:commit',read('mtengine:commit').split('execute if loaded 11 140')[0]+'''function mttide:admin/reset
execute if score #op mtg.match matches 3 run return run function mtengine:preview
execute in minecraft:overworld run function hub:depart
scoreboard players set #departed mtg.match 1''')
put('mtengine:preview','''scoreboard players set #phase mtg.match 0
execute as @a[tag=mtg.editor] run function mtgame:editor/arrive''')
put('mtgame:arena/step','function mtgame:arena/work')
put('mtgame:arena/claim','# Chunk tickets are managed by ArenaDistricts.')
put('mtgame:arena/corners','# Geometry is persistent in each district.')
put('mtengine:clear','\n'.join(line for line in read('mtengine:clear').splitlines() if 'mtengine:remove_' not in line))
for name in maps:
    path='mtgame:maps/'+name+'/arena/finish'
    put(path,read(path).replace('function mtgame:match/return_pending','function mtengine:clear\nfunction mtgame:match/return_pending'))
