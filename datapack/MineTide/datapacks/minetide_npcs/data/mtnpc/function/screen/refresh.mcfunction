scoreboard players set #screen_s mtn.sys 0
execute if score #wait mt.wave matches 1.. run function mtnpc:screen/seconds
execute store result storage mtnpc:screen values.wait int 1 run scoreboard players get #screen_s mtn.sys
execute store result storage mtnpc:screen values.goal int 1 run scoreboard players get #goal mtg.match
execute store result storage mtnpc:screen values.round int 1 run scoreboard players get #round mt.wave
execute store result storage mtnpc:screen values.alive int 1 run scoreboard players get #alive mt.wave
execute store result storage mtnpc:screen values.pending int 1 run scoreboard players get #pending mt.wave
execute store result storage mtnpc:screen values.north_iron int 1 run scoreboard players get #north mtn.iron
execute store result storage mtnpc:screen values.north_gold int 1 run scoreboard players get #north mtn.gold
execute store result storage mtnpc:screen values.north_diamond int 1 run scoreboard players get #north mtn.diamond
execute store result storage mtnpc:screen values.north_emerald int 1 run scoreboard players get #north mtn.emerald
execute store result storage mtnpc:screen values.east_iron int 1 run scoreboard players get #east mtn.iron
execute store result storage mtnpc:screen values.east_gold int 1 run scoreboard players get #east mtn.gold
execute store result storage mtnpc:screen values.east_diamond int 1 run scoreboard players get #east mtn.diamond
execute store result storage mtnpc:screen values.east_emerald int 1 run scoreboard players get #east mtn.emerald
execute if loaded 40 80 17 if block 40 80 17 minecraft:black_concrete_powder run function mtnpc:screen/north
execute if loaded 40 80 17 unless block 40 80 17 minecraft:black_concrete_powder run kill @e[type=minecraft:text_display,tag=mtn.screen_north]
execute if loaded 111 80 88 if block 111 80 88 minecraft:black_concrete_powder run function mtnpc:screen/east
execute if loaded 111 80 88 unless block 111 80 88 minecraft:black_concrete_powder run kill @e[type=minecraft:text_display,tag=mtn.screen_east]
