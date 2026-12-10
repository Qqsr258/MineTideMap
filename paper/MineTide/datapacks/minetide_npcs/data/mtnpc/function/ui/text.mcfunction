scoreboard players set @s mtn.open 0
scoreboard players set @s mtn.buy 0
scoreboard players enable @s mtn.buy
execute unless function mtnpc:ui/guard_shop run return 0
execute if score @s mtn.page matches 0 run tellraw @s {"translate":"minetide.text.83eff41a2e6c","fallback":"商店","color":"gold","bold":true}
execute if score @s mtn.page matches 0 run tellraw @s ["",{"text":"","color":"yellow","extra":[{"text":"","font":"minetide:shop","color":"white"}," ",{"translate":"minetide.text.6f0f16e0c098","fallback":"武器"}],"clickEvent":{"action":"run_command","value":"/trigger mtn.buy set 101"},"hoverEvent":{"action":"show_text","contents":{"translate":"minetide.text.aebdc8c00048","fallback":"左键打开"}}},"   ",{"text":"","color":"yellow","extra":[{"text":"","font":"minetide:shop","color":"white"}," ",{"translate":"minetide.text.51fd93fb6755","fallback":"道具"}],"clickEvent":{"action":"run_command","value":"/trigger mtn.buy set 102"},"hoverEvent":{"action":"show_text","contents":{"translate":"minetide.text.aebdc8c00048","fallback":"左键打开"}}},"   ",{"text":"","color":"yellow","extra":[{"text":"","font":"minetide:shop","color":"white"}," ",{"translate":"minetide.text.2e8e70958c4a","fallback":"升级"}],"clickEvent":{"action":"run_command","value":"/trigger mtn.buy set 103"},"hoverEvent":{"action":"show_text","contents":{"translate":"minetide.text.aebdc8c00048","fallback":"左键打开"}}}]
execute if score @s mtn.page matches 1 run function mtnpc:ui/page/weapons
execute if score @s mtn.page matches 2 run function mtnpc:ui/page/items
execute if score @s mtn.page matches 3 run function mtnpc:ui/page/upgrades
execute if score @s mtn.view matches 1 run function mtnpc:ui/balance/shop_north
execute if score @s mtn.view matches 2 run function mtnpc:ui/balance/shop_east
