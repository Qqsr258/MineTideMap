scoreboard players add #age mt.wave 1
execute if score #pending mt.wave matches 1.. run scoreboard players remove #delay mt.wave 1
execute if score #pending mt.wave matches 1.. if score #delay mt.wave matches ..0 run function mttide:fungus/pair
execute store result score #alive mt.wave if entity @e[type=#mttide:runners,tag=mt_tide,distance=0..]
execute if score #pending mt.wave matches 0 if score #alive mt.wave matches 0 run function mttide:world/finish
execute if score #age mt.wave matches 4200.. run function mttide:world/cancel
