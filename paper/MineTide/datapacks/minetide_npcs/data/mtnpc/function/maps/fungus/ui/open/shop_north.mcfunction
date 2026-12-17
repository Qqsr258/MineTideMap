execute unless entity @s[type=minecraft:player] run return 0
scoreboard players set @s mtn.open 0
scoreboard players set @s mtn.view 0
execute unless function mtnpc:ui/access/shop_north run return run tellraw @s {"translate":"minetide.shaft.variant.text.2731461b022c","fallback":"这是青队的商店，仅本队可用。","color":"red"}
scoreboard players set @s mtn.page 0
scoreboard players set @s mtn.view 1
scoreboard players set @s mtn.open 1
execute unless score #gui mtn.sys matches 1.. run function mtnpc:ui/text
