execute unless entity @s[type=minecraft:player] run return 0
execute unless function mtnpc:ui/guard_shop run return run tellraw @s {"translate":"minetide.text.68c74a166b04","fallback":"请在己方柜台前重新打开界面。","color":"red"}
execute unless score #match mtn.sys matches 1 run return run tellraw @s {"translate":"minetide.text.c06a49bac307","fallback":"本局已结束。","color":"gold"}
execute if score #wing mtn.sys matches 1 run return run function mtnpc:shop/north/reflect_scute
execute if score #wing mtn.sys matches 2 run return run function mtnpc:shop/east/reflect_scute
