from bake import *
dst=funcs(out)
def path(fn):
    k,f=fn.split(':')
    return dst[k]/(f+'.mcfunction')
def change(fn,a,b):
    f=path(fn)
    raw=f.read_text('utf8')
    if a not in raw: raise ValueError((fn,a))
    f.write_text(raw.replace(a,b),'utf8')
change('mtengine:commit','function mttide:admin/reset','''execute if score #active mt.maps matches 1 run function mtengine:restore_1
execute if score #active mt.maps matches 2 run function mtengine:restore_2
execute if score #active mt.maps matches 4..6 run function mtroller:match/reset''')
change('mtgame:match/begin','function mtgate:match/reset\n','')
change('mtgame:match/countdown','execute if score #countdown mtg.match matches 1 run title','execute if score #countdown mtg.match matches 0 run title')
change('mtgame:load','function mtgame:lobby/load','''function mtgame:lobby/load
execute if score #phase mtg.match matches 1..3 run function mtengine:recover''')
path('mtengine:recover').write_text('''# An interrupted game is discarded. Rebuild this dimension once before returning players.
scoreboard players set #build mt.maps 0
scoreboard players set #departed mtg.match 0
scoreboard players set #repair mt.edit 1
function mtgame:rank/discard
function mtgame:match/start_reset
''','utf8')
for key,pos in [('north','55.5 77 140.5 180 0'),('east','105.5 77 140.5 180 0'),('center','80.5 82 80.5 180 10')]:
    f=path('mtgame:editor/tp_'+key)
    if 'matches 3 in ' not in f.read_text('utf8'):
        with f.open('a',encoding='utf8') as outp:outp.write('execute if score #active mt.maps matches 3 in mtarena:fungus run tp @s '+pos+'\n')
change('mtgame:editor/enter','scoreboard players operation #next mt.maps = #choice mt.maps','function mtmaps:select_round')
change('mtgame:editor/reset_confirm','scoreboard players set #clear_edits mtg.match 1','scoreboard players set #repair mt.edit 1')
# Stop parsing thousands of retired fill functions at boot. Keep a migration manifest.
retire=['mtengine:build_next','mtengine:dispatch','mtgame:arena/dispatch','mtgame:arena/next']
obsolete=[path(f) for f in retire]
for name in maps:
    base=dst['mtgame']/'maps'/name/'arena'
    obsolete.extend((base/'part').glob('*.mcfunction'))
    obsolete.append(base/'next.mcfunction')
entries=[f.relative_to(out).as_posix() for f in obsolete if f.is_file()]
(out.parent/'retired.txt').write_text('\n'.join(entries),'utf8')
for item in entries:
    assert item.startswith('datapacks/minetide_npcs/data/') and item.endswith('.mcfunction')
    (out/item).unlink()
