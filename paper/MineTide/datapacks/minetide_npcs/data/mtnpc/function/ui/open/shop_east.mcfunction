execute unless entity @s[type=minecraft:player] run return 0
scoreboard players set @s mtn.open 0
scoreboard players set @s mtn.view 0
execute unless function mtnpc:ui/access/shop_east run return run tellraw @s {"translate":"minetide.text.9745e8849135","fallback":"这是橙队的商店，仅本队可用。","color":"red"}
scoreboard players set @s mtn.page 0
scoreboard players set @s mtn.view 2
scoreboard players set @s mtn.open 2
execute unless score #gui mtn.sys matches 1.. run function mtnpc:ui/text
