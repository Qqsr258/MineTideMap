execute if score @s mtn.kind matches 14 run function mtnpc:forge/check_old_bow
execute if score @s mtn.time matches -2 run return run function mtnpc:forge/claim
execute unless score @s mtn.time matches -1 run return 0
execute store result storage mtnpc:forge_tx args.id int 1 run scoreboard players get @s mtn.id
execute store result score #stored mtn.sys run function mtnpc:forge/exists with storage mtnpc:forge_tx args
execute unless score #stored mtn.sys matches 1 run return 0
execute if score @s mtn.kind matches 5 run function mtnpc:forge/check_retired_mace with storage mtnpc:forge_tx args
execute if score @s mtn.kind matches 12 run function mtnpc:forge/check_retired_mace with storage mtnpc:forge_tx args
execute if score @s mtn.kind matches 17 run function mtnpc:forge/check_retired_mace with storage mtnpc:forge_tx args
execute if score @s mtn.time matches -2 run return run function mtnpc:forge/claim
execute if score @s mtn.kind matches 11..18 store result score #quoted mtn.sys run scoreboard players get @s mtn.price
execute if score @s mtn.kind matches 11..18 run function mtnpc:forge/price with storage mtnpc:forge_tx args
execute if score @s mtn.kind matches 11..18 if score @s mtn.price matches 0 run scoreboard players set @s mtn.time -2
execute if score @s mtn.time matches -2 run return run function mtnpc:forge/claim
execute if score @s mtn.kind matches 11..18 unless score @s mtn.price = #quoted mtn.sys run return run tellraw @s [{"translate":"minetide.text.6d8815c8890f","fallback":"附魔报价已更新，费用 ","color":"aqua"},{"score":{"name":"@s","objective":"mtn.price"}},{"translate":"minetide.text.eff859c575b3","fallback":" 钻石。再次右键确认，左键取消取回。"}]
scoreboard players set #paid mtn.sys 0
execute if score @s mtn.kind matches 1..3 store result score #paid mtn.sys run function mtnpc:market/pay_basic
execute if score @s mtn.kind matches 4..8 store result score #paid mtn.sys run function mtnpc:market/pay_diamond
execute if score @s mtn.kind matches 9 store result score #paid mtn.sys run function mtnpc:market/pay_basic
execute if score @s mtn.kind matches 10 store result score #paid mtn.sys run function mtnpc:market/pay_material_diamond
execute if score @s mtn.kind matches 11..18 unless score @s mtn.kind matches 17 store result score #paid mtn.sys run function mtnpc:market/pay_enchant
execute unless score #paid mtn.sys matches 1 run return 0
scoreboard players set @s mtn.time 480
tag @s remove mtj.idle
tag @s remove mtj.relay
scoreboard players reset @s mtach.order
execute if function mtach:player/ensure_participant run scoreboard players operation @s mtach.order = #round mtg.match
function mtnpc:forge/bind
playsound minecraft:block.anvil.use block @s ~ ~ ~ 0.6 1
tellraw @s {"translate":"minetide.text.9c872a9ff008","fallback":"队库已扣款，开始锻造。","color":"aqua","italic":false}
