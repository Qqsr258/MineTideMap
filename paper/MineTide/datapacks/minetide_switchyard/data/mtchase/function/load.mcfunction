scoreboard objectives add mt.chase dummy
scoreboard objectives add mt.cnode dummy
scoreboard objectives add mt.cb dummy
scoreboard objectives add mt.ci dummy
scoreboard objectives add mt.bounce dummy
scoreboard players set #16 mt.chase 16
scoreboard players set #128 mt.chase 128
scoreboard players add #beat mt.chase 0
scoreboard players add #vision mt.chase 0
execute unless data storage mtchase:version {atlas:3} run function mtchase:atlas/load
scoreboard objectives add mt.detour dummy
execute unless data storage mtchase:version {edges:2} run function mtchase:edges/load
execute unless data storage mtchase:version {floor_fix:1} run function mtchase:atlas/clean
data modify storage mtchase:version floor_fix set value 1
