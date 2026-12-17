scoreboard objectives add mt.wayid dummy
scoreboard objectives add mt.track dummy
scoreboard objectives add mt.dseg dummy
scoreboard objectives add mt.dleft dummy
scoreboard objectives add mt.dcode dummy
scoreboard objectives add mt.dgate dummy
scoreboard objectives add mt.danchor dummy
scoreboard objectives add mt.dmiss dummy
scoreboard objectives add mt.sx dummy
scoreboard objectives add mt.sy dummy
scoreboard objectives add mt.sz dummy
scoreboard objectives add mt.sreg dummy
scoreboard objectives add mt.sgate dummy
scoreboard objectives add mt.blocked dummy
scoreboard objectives add mt.sfail dummy
team add mt_wave_path
team modify mt_wave_path collisionRule never
team modify mt_wave_path nametagVisibility never
function mttide:shaft/dual/flowload
function mttide:shaft/dual/upgrade
execute unless score #walkver mt.dseg matches 108 if score #active mt.wave matches 1 as @e[tag=mt_tide] at @s run function mttide:shaft/dual/migrate
scoreboard players set #walkver mt.dseg 108
execute store result score #walkers mt.dseg if entity @e[tag=mt_tide,tag=mt.walk]
execute store result score #returns mt.dseg if entity @e[tag=mt_tide,tag=mt.dual_return]
