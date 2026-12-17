fill 39 140 35 41 143 35 air
fill 38 140 35 38 144 35 stripped_spruce_log
fill 42 140 35 42 144 35 stripped_spruce_log
fill 38 144 35 42 144 35 spruce_log[axis=x]
setblock 40 145 35 ochre_froglight
execute positioned 40.5 144.28 34.93 unless entity @e[type=text_display,tag=mtg.sword_arena,distance=..1] run summon text_display ~ ~ ~ {Tags:["mtg.sword_arena"],billboard:"fixed",alignment:"center",Rotation:[180f,0f],Invulnerable:1b,shadow:1b,brightness:{block:15,sky:15},background:0,text:'{"text":"SWORD  PVP","bold":true,"color":"gold"}'}
