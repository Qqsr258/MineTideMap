execute if score @s mtn.kind matches 14 run function mtnpc:forge/check_old_bow
execute if score @s mtn.time matches -2 run return run function mtnpc:forge/claim
execute unless score @s mtn.time matches -1 run return 0
execute store result storage mtnpc:forge_tx args.id int 1 run scoreboard players get @s mtn.id
execute store result score #stored mtn.sys run function mtnpc:forge/exists with storage mtnpc:forge_tx args
execute unless score #stored mtn.sys matches 1 run return 0
execute if score @s mtn.kind matches 11..17 run function mtnpc:forge/price with storage mtnpc:forge_tx args
scoreboard players set #paid mtn.sys 0
execute if score @s mtn.kind matches 1..3 store result score #paid mtn.sys run function mtnpc:market/pay_basic
execute if score @s mtn.kind matches 4..8 store result score #paid mtn.sys run function mtnpc:market/pay_diamond
execute if score @s mtn.kind matches 9 store result score #paid mtn.sys run function mtnpc:market/pay_basic
execute if score @s mtn.kind matches 10 store result score #paid mtn.sys run function mtnpc:market/pay_material_diamond
execute if score @s mtn.kind matches 11..17 store result score #paid mtn.sys run function mtnpc:market/pay_enchant
execute unless score #paid mtn.sys matches 1 run return 0
scoreboard players set @s mtn.time 480
function mtnpc:forge/bind
playsound minecraft:block.anvil.use block @s ~ ~ ~ 0.6 1
tellraw @s {"translate":"minetide.text.9c872a9ff008","fallback":"队库已扣款，开始锻造。","color":"aqua","italic":false}
