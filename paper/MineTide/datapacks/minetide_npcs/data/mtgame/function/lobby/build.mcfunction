fill 29 139 13 51 149 35 minecraft:deepslate_tiles hollow
fill 30 139 14 50 139 34 minecraft:spruce_planks
fill 39 139 14 41 139 34 minecraft:polished_tuff
fill 30 139 23 50 139 25 minecraft:polished_tuff
fill 30 141 35 50 146 35 minecraft:tinted_glass
fill 29 141 16 29 146 32 minecraft:cyan_stained_glass
fill 51 141 16 51 146 32 minecraft:orange_stained_glass
fill 29 139 13 29 149 13 minecraft:stripped_spruce_log
fill 29 139 35 29 149 35 minecraft:stripped_spruce_log
fill 40 139 13 40 149 13 minecraft:stripped_spruce_log
fill 40 139 35 40 149 35 minecraft:stripped_spruce_log
fill 51 139 13 51 149 13 minecraft:stripped_spruce_log
fill 51 139 35 51 149 35 minecraft:stripped_spruce_log
fill 29 148 15 51 148 15 minecraft:stripped_spruce_log[axis=x]
fill 29 140 15 29 148 15 minecraft:stripped_spruce_log
fill 51 140 15 51 148 15 minecraft:stripped_spruce_log
setblock 34 148 15 minecraft:ochre_froglight
setblock 46 148 15 minecraft:ochre_froglight
fill 29 148 20 51 148 20 minecraft:stripped_spruce_log[axis=x]
fill 29 140 20 29 148 20 minecraft:stripped_spruce_log
fill 51 140 20 51 148 20 minecraft:stripped_spruce_log
setblock 34 148 20 minecraft:ochre_froglight
setblock 46 148 20 minecraft:ochre_froglight
fill 29 148 24 51 148 24 minecraft:stripped_spruce_log[axis=x]
fill 29 140 24 29 148 24 minecraft:stripped_spruce_log
fill 51 140 24 51 148 24 minecraft:stripped_spruce_log
setblock 34 148 24 minecraft:ochre_froglight
setblock 46 148 24 minecraft:ochre_froglight
fill 29 148 28 51 148 28 minecraft:stripped_spruce_log[axis=x]
fill 29 140 28 29 148 28 minecraft:stripped_spruce_log
fill 51 140 28 51 148 28 minecraft:stripped_spruce_log
setblock 34 148 28 minecraft:ochre_froglight
setblock 46 148 28 minecraft:ochre_froglight
fill 29 148 33 51 148 33 minecraft:stripped_spruce_log[axis=x]
fill 29 140 33 29 148 33 minecraft:stripped_spruce_log
fill 51 140 33 51 148 33 minecraft:stripped_spruce_log
setblock 34 148 33 minecraft:ochre_froglight
setblock 46 148 33 minecraft:ochre_froglight
setblock 34 147 20 minecraft:chain
setblock 34 146 20 minecraft:lantern[hanging=true]
setblock 46 147 20 minecraft:chain
setblock 46 146 20 minecraft:lantern[hanging=true]
setblock 34 147 28 minecraft:chain
setblock 34 146 28 minecraft:lantern[hanging=true]
setblock 46 147 28 minecraft:chain
setblock 46 146 28 minecraft:lantern[hanging=true]
fill 33 139 15 35 139 17 minecraft:cyan_concrete
fill 39 139 15 41 139 17 minecraft:lime_concrete
fill 45 139 15 47 139 17 minecraft:orange_concrete
fill 33 139 33 35 139 33 minecraft:light_blue_concrete
fill 45 139 33 47 139 33 minecraft:white_concrete
fill 51 141 15 51 143 33 minecraft:dark_oak_planks
scoreboard players set #room mtg.match 2
function mtgame:lobby/place_rulebook
execute if entity 995ef98e-cbba-565c-8e10-3764f5f02e6e run tp 995ef98e-cbba-565c-8e10-3764f5f02e6e 30.7 140 24.5
execute if entity 995ef98e-cbba-565c-8e10-3764f5f02e6e run data merge entity 995ef98e-cbba-565c-8e10-3764f5f02e6e {Rotation:[-90f,0f],NoGravity:1b,Marker:1b,NoBasePlate:1b,ShowArms:1b,DisabledSlots:4144959,HandItems:[{id:"minecraft:mace",count:1},{}],ArmorItems:[{id:"minecraft:netherite_boots",count:1},{id:"minecraft:netherite_leggings",count:1},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:3949738}}},{id:"minecraft:player_head",count:1,components:{"minecraft:profile":{name:"qingqusanren",id:[I;1112686353,-102284360,-1700500533,-544835733],properties:[{"name":"textures","value":"ewogICJ0aW1lc3RhbXAiIDogMTc5NTYwODU3NDUwMiwKICAicHJvZmlsZUlkIiA6ICI0MjUyM2YxMWY5ZTc0M2I4OWFhNDZiY2JkZjg2Nzc2YiIsCiAgInByb2ZpbGVOYW1lIiA6ICJxaW5ncXVzYW5yZW4iLAogICJzaWduYXR1cmVSZXF1aXJlZCIgOiB0cnVlLAogICJ0ZXh0dXJlcyIgOiB7CiAgICAiU0tJTiIgOiB7CiAgICAgICJ1cmwiIDogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvY2U1M2MyM2Q3YTJiZDQ1YThjNjZhYTI0ZTliNjI3NjQ3ZDZjZmY1ZThkNWQ2NGE2NGFmNzZmMzMyN2Q5NzdkZSIKICAgIH0sCiAgICAiQ0FQRSIgOiB7CiAgICAgICJ1cmwiIDogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMjM0MGMwZTAzZGQyNGExMWIxNWE4YjMzYzJhN2U5ZTMyYWJiMjA1MWIyNDgxZDBiYTdkZWZkNjM1Y2E3YTkzMyIKICAgIH0KICB9Cn0=","signature":"b07fd44OLwziSdXzf/v6lh46Y0GaMPYL5ZSbavhGEwN19HRTxXkHZI8ZAsUHCN4U9AV8U5dZcO8I1SKNrSlVSOLQfUWTv8Sce8FR4hfVMh1B22n+LNxjflFL55DfbA2A/KT/tsFb1BlBiBDt2WrwkrgkNMxYYafjKxyhBcNY7qKU7dcJjcD6HT4z++QaUyuWd7yDpXHVO9aG8JcbA2VSQ1LRV4j8N5ifDVravYEU6T3EuKYlN0289pOYUofuDvGe2bzoiqut9nTgSkIlYZSeoivTTvBKtY8b2k9+kPUwHrtTDr0R/Ncd1MDsOA30nirt3tLefeW4wAmuIBrqlI87xmEfEqvbKg8HuAmDxyhGiV236iJJfMjjB6gx8sThV+y5lXE5lzGXTX0DJSTXO9B24dBryEHNxmKHtuV4Ux3YDaQ7MDh/EMwM+hjknx4Pi+w0vEJRUYUYSjJftAF+3PZDm2u/Wfj10biLt2FpDXY+GQEVKxF2ID/LLe9ht48NfEuIsxO62j7vNpFm+7qmB8YdrqwOhnvTur/3BBi29yiYdKFv4/w2oD/zd9B2fFSbPwjPMjSj4DYnmyXoJt3Ynl/rCaS7em0rblW3MeyW4PaEScDOj5ZJHGhwPsEgRwBIyH7k/Tzx5baU+dreZ2kopmLspO0b0Ym1yrR2Vz4rgjiruCk="}]}}}],Pose:{Head:[12f,-9f,-5f],Body:[24f,-8f,-6f],RightArm:[138f,-14f,-20f],LeftArm:[113f,12f,30f],RightLeg:[0f,0f,0f],LeftLeg:[39f,9f,-12f]}}
execute unless entity 995ef98e-cbba-565c-8e10-3764f5f02e6e run summon minecraft:armor_stand 30.7 140 24.5 {UUID:[I;-1721828978,-876980644,-1911539868,-168808850],Tags:["mtg.credits","mtg.credit_smith"],Invulnerable:1b,Rotation:[-90f,0f],NoGravity:1b,Marker:1b,NoBasePlate:1b,ShowArms:1b,DisabledSlots:4144959,HandItems:[{id:"minecraft:mace",count:1},{}],ArmorItems:[{id:"minecraft:netherite_boots",count:1},{id:"minecraft:netherite_leggings",count:1},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:3949738}}},{id:"minecraft:player_head",count:1,components:{"minecraft:profile":{name:"qingqusanren",id:[I;1112686353,-102284360,-1700500533,-544835733],properties:[{"name":"textures","value":"ewogICJ0aW1lc3RhbXAiIDogMTc5NTYwODU3NDUwMiwKICAicHJvZmlsZUlkIiA6ICI0MjUyM2YxMWY5ZTc0M2I4OWFhNDZiY2JkZjg2Nzc2YiIsCiAgInByb2ZpbGVOYW1lIiA6ICJxaW5ncXVzYW5yZW4iLAogICJzaWduYXR1cmVSZXF1aXJlZCIgOiB0cnVlLAogICJ0ZXh0dXJlcyIgOiB7CiAgICAiU0tJTiIgOiB7CiAgICAgICJ1cmwiIDogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvY2U1M2MyM2Q3YTJiZDQ1YThjNjZhYTI0ZTliNjI3NjQ3ZDZjZmY1ZThkNWQ2NGE2NGFmNzZmMzMyN2Q5NzdkZSIKICAgIH0sCiAgICAiQ0FQRSIgOiB7CiAgICAgICJ1cmwiIDogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMjM0MGMwZTAzZGQyNGExMWIxNWE4YjMzYzJhN2U5ZTMyYWJiMjA1MWIyNDgxZDBiYTdkZWZkNjM1Y2E3YTkzMyIKICAgIH0KICB9Cn0=","signature":"b07fd44OLwziSdXzf/v6lh46Y0GaMPYL5ZSbavhGEwN19HRTxXkHZI8ZAsUHCN4U9AV8U5dZcO8I1SKNrSlVSOLQfUWTv8Sce8FR4hfVMh1B22n+LNxjflFL55DfbA2A/KT/tsFb1BlBiBDt2WrwkrgkNMxYYafjKxyhBcNY7qKU7dcJjcD6HT4z++QaUyuWd7yDpXHVO9aG8JcbA2VSQ1LRV4j8N5ifDVravYEU6T3EuKYlN0289pOYUofuDvGe2bzoiqut9nTgSkIlYZSeoivTTvBKtY8b2k9+kPUwHrtTDr0R/Ncd1MDsOA30nirt3tLefeW4wAmuIBrqlI87xmEfEqvbKg8HuAmDxyhGiV236iJJfMjjB6gx8sThV+y5lXE5lzGXTX0DJSTXO9B24dBryEHNxmKHtuV4Ux3YDaQ7MDh/EMwM+hjknx4Pi+w0vEJRUYUYSjJftAF+3PZDm2u/Wfj10biLt2FpDXY+GQEVKxF2ID/LLe9ht48NfEuIsxO62j7vNpFm+7qmB8YdrqwOhnvTur/3BBi29yiYdKFv4/w2oD/zd9B2fFSbPwjPMjSj4DYnmyXoJt3Ynl/rCaS7em0rblW3MeyW4PaEScDOj5ZJHGhwPsEgRwBIyH7k/Tzx5baU+dreZ2kopmLspO0b0Ym1yrR2Vz4rgjiruCk="}]}}}],Pose:{Head:[12f,-9f,-5f],Body:[24f,-8f,-6f],RightArm:[138f,-14f,-20f],LeftArm:[113f,12f,30f],RightLeg:[0f,0f,0f],LeftLeg:[39f,9f,-12f]}}
execute if entity 1f88677d-4cba-5c1f-bb2a-c217de8a76c1 run tp 1f88677d-4cba-5c1f-bb2a-c217de8a76c1 30.7 141.05 27.0
execute unless entity 1f88677d-4cba-5c1f-bb2a-c217de8a76c1 run summon minecraft:text_display 30.7 141.05 27.0 {UUID:[I;529033085,1287281695,-1154825705,-561350975],Tags:["mtg.credits","mtg.credit_title"],Invulnerable:1b,Rotation:[-90f,0f],billboard:"fixed",alignment:"center",background:0,shadow:1b,line_width:256,brightness:{block:15,sky:15},transformation:{scale:[1.7f,1.7f,1f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},text:"{\"translate\":\"minetide.ui.title\",\"fallback\":\"MineTide\",\"color\":\"#ff941f\",\"bold\":true}"}
execute if entity 2ea5f3db-c332-5a28-b017-5d9c34963c98 run tp 2ea5f3db-c332-5a28-b017-5d9c34963c98 31.1 140.09 24.5
execute unless entity 2ea5f3db-c332-5a28-b017-5d9c34963c98 run summon minecraft:text_display 31.1 140.09 24.5 {UUID:[I;782627803,-1020110296,-1340645988,882261144],Tags:["mtg.credits","mtg.credit_creator"],Invulnerable:1b,Rotation:[-90f,0f],billboard:"fixed",alignment:"center",background:0,shadow:1b,line_width:256,brightness:{block:15,sky:15},transformation:{scale:[0.82f,0.82f,1f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},text:"{\"text\":\"created by\\n\",\"color\":\"green\",\"bold\":false,\"extra\":[{\"text\":\"qingqusanren\",\"color\":\"white\",\"bold\":true}]}"}
execute if entity 87e689e1-9c7a-5561-937a-7129b55a9573 run tp 87e689e1-9c7a-5561-937a-7129b55a9573 30.5 140.65 22.5
execute unless entity 87e689e1-9c7a-5561-937a-7129b55a9573 run summon minecraft:text_display 30.5 140.65 22.5 {UUID:[I;-2014934559,-1669704351,-1820692183,-1252354701],Tags:["mtg.credits","mtg.credit_assistant"],Invulnerable:1b,Rotation:[-90f,0f],billboard:"fixed",alignment:"center",background:0,shadow:1b,line_width:256,brightness:{block:15,sky:15},transformation:{scale:[0.84f,0.84f,1f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},text:"{\"text\":\"assisted by\\n\",\"color\":\"green\",\"bold\":false,\"extra\":[{\"text\":\"ChatGPT\",\"color\":\"white\",\"bold\":true}]}"}
execute unless block 30 140 22 minecraft:player_head[rotation=12] run setblock 30 140 22 minecraft:player_head[rotation=12]
execute if entity 736e7f2c-69db-542f-8bdb-b78294513bb1 run tp 736e7f2c-69db-542f-8bdb-b78294513bb1 30.5 140.25 22.5
execute unless entity 736e7f2c-69db-542f-8bdb-b78294513bb1 run summon minecraft:item_display 30.5 140.25 22.5 {UUID:[I;1936621356,1775981615,-1948534910,-1806615631],Tags:["mtg.credits","mtg.credit_logo"],Invulnerable:1b,item_display:"none",item:{id:"minecraft:player_head",count:1,components:{"minecraft:item_model":"minetide:chatgpt_head"}},transformation:{scale:[0.57f,0.57f,0.57f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
function mtgame:lobby/wall/install
execute if score #pvp mtg.match matches 1 run function mtgame:lobby/pvp/door
execute unless score #pvp mtg.match matches 1 run schedule function mtgame:lobby/pvp/install 3t replace
