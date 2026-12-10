execute if block 34 142 14 minecraft:spruce_wall_sign[facing=south] run setblock 34 142 14 air
execute if entity 2ec6ecef-9e04-5a01-813e-3b66231fc917 run tp 2ec6ecef-9e04-5a01-813e-3b66231fc917 34.500 142.000 16.500
execute if entity 2ec6ecef-9e04-5a01-813e-3b66231fc917 run data merge entity 2ec6ecef-9e04-5a01-813e-3b66231fc917 {billboard:"center",Rotation:[0f,0f]}
execute if entity d7e39c71-6b7a-5796-bd43-b828c6682bfc run tp d7e39c71-6b7a-5796-bd43-b828c6682bfc 34.500 142.000 16.500
execute if block 40 142 14 minecraft:spruce_wall_sign[facing=south] run setblock 40 142 14 air
execute if entity 9d4921dd-a3fa-5ca8-b5b5-f2aa4aad93a1 run tp 9d4921dd-a3fa-5ca8-b5b5-f2aa4aad93a1 40.500 142.000 16.500
execute if entity 9d4921dd-a3fa-5ca8-b5b5-f2aa4aad93a1 run data merge entity 9d4921dd-a3fa-5ca8-b5b5-f2aa4aad93a1 {billboard:"center",Rotation:[0f,0f]}
execute if entity b5c0ea1e-6f86-564b-b9d2-f1bb482f61b8 run tp b5c0ea1e-6f86-564b-b9d2-f1bb482f61b8 40.500 142.000 16.500
execute if block 46 142 14 minecraft:spruce_wall_sign[facing=south] run setblock 46 142 14 air
execute if entity 62ffb463-f934-5cfa-a5a3-ac0c25ae3e47 run tp 62ffb463-f934-5cfa-a5a3-ac0c25ae3e47 46.500 142.000 16.500
execute if entity 62ffb463-f934-5cfa-a5a3-ac0c25ae3e47 run data merge entity 62ffb463-f934-5cfa-a5a3-ac0c25ae3e47 {billboard:"center",Rotation:[0f,0f]}
execute if entity ecdeadd3-6bd2-5e68-b41a-7e7701463008 run tp ecdeadd3-6bd2-5e68-b41a-7e7701463008 46.500 142.000 16.500
execute if block 34 142 34 minecraft:spruce_wall_sign[facing=north] run setblock 34 142 34 air
execute if block 46 142 34 minecraft:spruce_wall_sign[facing=north] run setblock 46 142 34 air
kill @e[tag=mtg.panel_goal]
kill @e[tag=mtg.panel_limit]
kill @e[tag=mtg.panel_growth]
kill @e[tag=mtg.panel_wavegap]
kill @e[tag=mtg.panel_step_20]
kill @e[tag=mtg.panel_step_21]
kill @e[tag=mtg.panel_step_22]
kill @e[tag=mtg.panel_step_23]
kill @e[tag=mtg.panel_step_24]
kill @e[tag=mtg.panel_step_25]
kill @e[tag=mtg.panel_step_26]
kill @e[tag=mtg.panel_step_27]
kill @e[tag=mtg.panel_action_10]
kill @e[tag=mtg.panel_action_11]
kill @e[tag=mtg.panel_action_13]
kill @e[tag=mtg.panel_action_14]
kill @e[tag=mtg.panel_action_16]
execute if block 50 143 16 minecraft:spruce_wall_sign[facing=west] run setblock 50 143 16 air
execute if block 50 143 17 minecraft:spruce_wall_sign[facing=west] run setblock 50 143 17 air
execute if block 50 143 18 minecraft:spruce_wall_sign[facing=west] run setblock 50 143 18 air
execute if block 50 143 23 minecraft:spruce_wall_sign[facing=west] run setblock 50 143 23 air
execute if block 50 143 24 minecraft:spruce_wall_sign[facing=west] run setblock 50 143 24 air
execute if block 50 143 25 minecraft:spruce_wall_sign[facing=west] run setblock 50 143 25 air
execute if block 50 143 30 minecraft:spruce_wall_sign[facing=west] run setblock 50 143 30 air
execute if block 50 143 31 minecraft:spruce_wall_sign[facing=west] run setblock 50 143 31 air
execute if block 50 143 32 minecraft:spruce_wall_sign[facing=west] run setblock 50 143 32 air
execute if block 50 141 17 minecraft:spruce_wall_sign[facing=west] run setblock 50 141 17 air
execute if block 50 141 22 minecraft:spruce_wall_sign[facing=west] run setblock 50 141 22 air
execute if block 50 141 27 minecraft:spruce_wall_sign[facing=west] run setblock 50 141 27 air
execute if block 50 141 31 minecraft:spruce_wall_sign[facing=west] run setblock 50 141 31 air
kill @e[tag=mtg.panel,x=50,y=139,z=14,dx=4,dy=7,dz=20]
kill @e[tag=mtmaps.panel]
fill 51 140 14 51 144 34 minecraft:dark_oak_planks
execute if data block 46 140 34 Book.components."minecraft:written_book_content"{author:"MineTide"} run data modify block 46 140 34 Book.components."minecraft:written_book_content".pages[1].raw set value "[\"\",{\"translate\":\"minetide.text.8557747fc1f7\",\"fallback\":\"选队与开局\",\"color\":\"dark_red\",\"bold\":true},\"\\n\\n\",{\"translate\":\"minetide.shaft.variant.text.0f0a7d8c4dcd\",\"fallback\":\"踩青砖加入青队，橙砖加入橙队，绿砖自动分队。每队最多四人。所有玩家都可在东墙调整规则并开局。\",\"color\":\"black\"}]"
function mtgame:lobby/wall/ensure
scoreboard players set #panels mtg.match 5
