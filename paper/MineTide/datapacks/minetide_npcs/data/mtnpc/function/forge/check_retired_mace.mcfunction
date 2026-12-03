$execute unless score @s mtn.kind matches 17 unless data storage mtnpc:orders entries.p$(id){id:"minecraft:mace"} run return 0
scoreboard players set @s mtn.time -2
tellraw @s {"translate":"minetide.text.363c17a7103f","fallback":"旧重锤配方已停用，可取回重锤后重新附魔。","color":"gold","italic":false}
