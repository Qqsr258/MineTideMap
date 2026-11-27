execute if score #merged mt.wave matches 1 run return run function mttide:spawn/merged
execute unless score #batch mt.wave matches 1.. run return run function mttide:spawn/single
scoreboard players set #delay mt.wave 10
execute if score #source mt.wave matches 0 run return run function mttide:spawn/check_n
function mttide:spawn/check_e
