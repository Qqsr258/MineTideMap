execute if items entity @s weapon.mainhand minecraft:leather_chestplate[minecraft:custom_data~{mtg_team_coat:1b}] run return 0
scoreboard players operation #forge_kind mtn.sys = #kind mtn.sys
scoreboard players operation #forge_wing mtn.sys = #wing mtn.sys
scoreboard players set #forge_count mtn.sys 1
execute if data entity @s SelectedItem.count store result score #forge_count mtn.sys run data get entity @s SelectedItem.count
execute unless score @s mtn.id matches 1.. run function mtnpc:forge/id
execute store result storage mtnpc:forge_tx args.id int 1 run scoreboard players get @s mtn.id
function mtnpc:forge/store with storage mtnpc:forge_tx args
execute unless score #stored mtn.sys matches 1 run return run tellraw @s {"translate":"minetide.text.90fad6288a2a","fallback":"已有寄存装备或无法保存主手物品，队库未扣款。","color":"gold","italic":false}
scoreboard players set #removed mtn.sys 0
execute if score #forge_count mtn.sys matches 2.. store success score #removed mtn.sys run item modify entity @s weapon.mainhand mtnpc:forge/take_one
execute unless score #forge_count mtn.sys matches 2.. store success score #removed mtn.sys run item replace entity @s weapon.mainhand with minecraft:air
execute unless score #removed mtn.sys matches 1 run function mtnpc:forge/finish with storage mtnpc:forge_tx args
execute unless score #removed mtn.sys matches 1 run return run tellraw @s {"translate":"minetide.text.91407e7b5dbf","fallback":"无法接过当前主手的装备，未建立订单。","color":"gold","italic":false}
scoreboard players operation @s mtn.job = #forge_wing mtn.sys
scoreboard players operation @s mtn.kind = #forge_kind mtn.sys
scoreboard players set @s mtn.time -1
function mtnpc:forge/bind
execute if score @s mtn.kind matches 9 run tellraw @s {"translate":"minetide.text.f0b8c117f43b","fallback":"升为铁质，费用 2 铁 1 金。再次右键确认，左键取消取回。","color":"aqua","italic":false}
execute if score @s mtn.kind matches 10 run tellraw @s {"translate":"minetide.text.3d03c696a4de","fallback":"升为钻石，费用 5 铁 3 金 1 钻石。再次右键确认，左键取消取回。","color":"aqua","italic":false}
execute if score @s mtn.kind matches 11..18 run function mtnpc:forge/price with storage mtnpc:forge_tx args
execute if score @s mtn.kind matches 11 run tellraw @s [{"translate":"minetide.text.ef55ceddc891","fallback":"附魔后","color":"aqua"},{"translate":"minetide.text.8dbf660891c7","fallback":" 保护 "},{"score":{"name":"#next_protection","objective":"mtn.sys"}},{"translate":"minetide.text.f517bf5352ef","fallback":"，费用 "},{"score":{"name":"@s","objective":"mtn.price"}},{"translate":"minetide.text.eff859c575b3","fallback":" 钻石。再次右键确认，左键取消取回。"}]
execute if score @s mtn.kind matches 12 run tellraw @s [{"translate":"minetide.text.ef55ceddc891","fallback":"附魔后","color":"aqua"},{"translate":"minetide.text.1319bc50bd78","fallback":" 锋利 "},{"score":{"name":"#next_sharpness","objective":"mtn.sys"}},{"translate":"minetide.text.f517bf5352ef","fallback":"，费用 "},{"score":{"name":"@s","objective":"mtn.price"}},{"translate":"minetide.text.eff859c575b3","fallback":" 钻石。再次右键确认，左键取消取回。"}]
execute if score @s mtn.kind matches 13 run tellraw @s [{"translate":"minetide.text.ef55ceddc891","fallback":"附魔后","color":"aqua"},{"translate":"minetide.text.f19c7597bdf8","fallback":" 效率 "},{"score":{"name":"#next_efficiency","objective":"mtn.sys"}},{"translate":"minetide.text.9d7ecfbd70b7","fallback":" 时运 "},{"score":{"name":"#next_fortune","objective":"mtn.sys"}},{"translate":"minetide.text.f517bf5352ef","fallback":"，费用 "},{"score":{"name":"@s","objective":"mtn.price"}},{"translate":"minetide.text.eff859c575b3","fallback":" 钻石。再次右键确认，左键取消取回。"}]
execute if score @s mtn.kind matches 14 run tellraw @s [{"translate":"minetide.text.ef55ceddc891","fallback":"附魔后","color":"aqua"},{"translate":"minetide.text.3e6aa8e31f69","fallback":" 力量 "},{"score":{"name":"#next_power","objective":"mtn.sys"}},{"translate":"minetide.text.7a3ee040de40","fallback":" 快速装填 "},{"score":{"name":"#next_quick_charge","objective":"mtn.sys"}},{"translate":"minetide.text.f517bf5352ef","fallback":"，费用 "},{"score":{"name":"@s","objective":"mtn.price"}},{"translate":"minetide.text.eff859c575b3","fallback":" 钻石。再次右键确认，左键取消取回。"}]
execute if score @s mtn.kind matches 15 run tellraw @s [{"translate":"minetide.text.ef55ceddc891","fallback":"附魔后","color":"aqua"},{"translate":"minetide.text.f19c7597bdf8","fallback":" 效率 "},{"score":{"name":"#next_efficiency","objective":"mtn.sys"}},{"translate":"minetide.text.9d7ecfbd70b7","fallback":" 时运 "},{"score":{"name":"#next_fortune","objective":"mtn.sys"}},{"translate":"minetide.text.f517bf5352ef","fallback":"，费用 "},{"score":{"name":"@s","objective":"mtn.price"}},{"translate":"minetide.text.eff859c575b3","fallback":" 钻石。再次右键确认，左键取消取回。"}]
execute if score @s mtn.kind matches 16 run tellraw @s [{"translate":"minetide.text.ef55ceddc891","fallback":"附魔后","color":"aqua"},{"translate":"minetide.text.9d7ecfbd70b7","fallback":" 时运 "},{"score":{"name":"#next_fortune","objective":"mtn.sys"}},{"translate":"minetide.text.f517bf5352ef","fallback":"，费用 "},{"score":{"name":"@s","objective":"mtn.price"}},{"translate":"minetide.text.eff859c575b3","fallback":" 钻石。再次右键确认，左键取消取回。"}]
execute if score @s mtn.kind matches 18 run tellraw @s [{"translate":"minetide.text.ef55ceddc891","fallback":"附魔后","color":"aqua"},{"translate":"minetide.text.17caaefa751e","fallback":" 风爆 "},{"score":{"name":"#next_wind_burst","objective":"mtn.sys"}},{"translate":"minetide.text.f517bf5352ef","fallback":"，费用 "},{"score":{"name":"@s","objective":"mtn.price"}},{"translate":"minetide.text.eff859c575b3","fallback":" 钻石。再次右键确认，左键取消取回。"}]
