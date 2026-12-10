execute if score #match mtn.sys matches 1 if score #north mtn.speed matches 1 run effect give @a[tag=mtg.kitted,team=mt_north,gamemode=!spectator] minecraft:speed 2 0 true
execute if score #match mtn.sys matches 1 if score #north mtn.speed matches 1 run tag @a[tag=mtg.kitted,team=mt_north,gamemode=!spectator] add mtn.perk_speed
execute if score #match mtn.sys matches 1 if score #east mtn.speed matches 1 run effect give @a[tag=mtg.kitted,team=mt_east,gamemode=!spectator] minecraft:speed 2 0 true
execute if score #match mtn.sys matches 1 if score #east mtn.speed matches 1 run tag @a[tag=mtg.kitted,team=mt_east,gamemode=!spectator] add mtn.perk_speed
execute as @a[tag=mtn.perk_speed] run function mtnpc:perks/check_speed
execute if score #match mtn.sys matches 1 if score #north mtn.haste matches 1 run effect give @a[tag=mtg.kitted,team=mt_north,gamemode=!spectator] minecraft:haste 2 0 true
execute if score #match mtn.sys matches 1 if score #north mtn.haste matches 1 run tag @a[tag=mtg.kitted,team=mt_north,gamemode=!spectator] add mtn.perk_haste
execute if score #match mtn.sys matches 1 if score #east mtn.haste matches 1 run effect give @a[tag=mtg.kitted,team=mt_east,gamemode=!spectator] minecraft:haste 2 0 true
execute if score #match mtn.sys matches 1 if score #east mtn.haste matches 1 run tag @a[tag=mtg.kitted,team=mt_east,gamemode=!spectator] add mtn.perk_haste
execute as @a[tag=mtn.perk_haste] run function mtnpc:perks/check_haste
execute if score #match mtn.sys matches 1 if score #north mtn.strength matches 1 run effect give @a[tag=mtg.kitted,team=mt_north,gamemode=!spectator] minecraft:strength 2 0 true
execute if score #match mtn.sys matches 1 if score #north mtn.strength matches 1 run tag @a[tag=mtg.kitted,team=mt_north,gamemode=!spectator] add mtn.perk_strength
execute if score #match mtn.sys matches 1 if score #east mtn.strength matches 1 run effect give @a[tag=mtg.kitted,team=mt_east,gamemode=!spectator] minecraft:strength 2 0 true
execute if score #match mtn.sys matches 1 if score #east mtn.strength matches 1 run tag @a[tag=mtg.kitted,team=mt_east,gamemode=!spectator] add mtn.perk_strength
execute as @a[tag=mtn.perk_strength] run function mtnpc:perks/check_strength
execute if score #match mtn.sys matches 1 if score #north mtn.resistance matches 1 run effect give @a[tag=mtg.kitted,team=mt_north,gamemode=!spectator] minecraft:resistance 2 0 true
execute if score #match mtn.sys matches 1 if score #north mtn.resistance matches 1 run tag @a[tag=mtg.kitted,team=mt_north,gamemode=!spectator] add mtn.perk_resistance
execute if score #match mtn.sys matches 1 if score #east mtn.resistance matches 1 run effect give @a[tag=mtg.kitted,team=mt_east,gamemode=!spectator] minecraft:resistance 2 0 true
execute if score #match mtn.sys matches 1 if score #east mtn.resistance matches 1 run tag @a[tag=mtg.kitted,team=mt_east,gamemode=!spectator] add mtn.perk_resistance
execute as @a[tag=mtn.perk_resistance] run function mtnpc:perks/check_resistance
execute as @a[tag=mtn.perk_vitality] run function mtnpc:perks/vitality
execute if score #match mtn.sys matches 1 as @a[tag=mtg.asym,tag=mtg.kitted,gamemode=!spectator] if score @s mtg.round = #round mtg.match run function mtnpc:perks/asym_vitality
execute if score #match mtn.sys matches 1 if score #north mtn.vitality matches 1 as @a[tag=mtg.kitted,tag=!mtn.perk_vitality,team=mt_north,gamemode=!spectator] run function mtnpc:perks/vitality
execute if score #match mtn.sys matches 1 if score #east mtn.vitality matches 1 as @a[tag=mtg.kitted,tag=!mtn.perk_vitality,team=mt_east,gamemode=!spectator] run function mtnpc:perks/vitality
