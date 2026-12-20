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
execute if loaded 61 79 139 run kill @e[tag=mtf.north_board]
execute if loaded 61 79 139 if block 61 79 139 black_concrete run function mtnpc:maps/fungus/screen/north
execute if loaded 99 79 139 run kill @e[tag=mtf.east_board]
execute if loaded 99 79 139 if block 99 79 139 black_concrete run function mtnpc:maps/fungus/screen/east
