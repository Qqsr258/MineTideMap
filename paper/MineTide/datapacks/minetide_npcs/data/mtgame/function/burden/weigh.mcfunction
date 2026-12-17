scoreboard players set @s mtg.kg 0
execute store result score #count mtg.kg if items entity @s hotbar.* minecraft:iron_ingot
execute store result score #slot mtg.kg if items entity @s inventory.* minecraft:iron_ingot
scoreboard players operation #count mtg.kg += #slot mtg.kg
execute store result score #slot mtg.kg if items entity @s weapon.offhand minecraft:iron_ingot
scoreboard players operation #count mtg.kg += #slot mtg.kg
execute if score @s mtg.tmp_iron matches 1.. run scoreboard players operation #count mtg.kg += @s mtg.tmp_iron
scoreboard players operation #count mtg.kg *= #iron_ingot mtg.kg
scoreboard players operation @s mtg.kg += #count mtg.kg
execute store result score #count mtg.kg if items entity @s hotbar.* minecraft:gold_ingot
execute store result score #slot mtg.kg if items entity @s inventory.* minecraft:gold_ingot
scoreboard players operation #count mtg.kg += #slot mtg.kg
execute store result score #slot mtg.kg if items entity @s weapon.offhand minecraft:gold_ingot
scoreboard players operation #count mtg.kg += #slot mtg.kg
execute if score @s mtg.tmp_gold matches 1.. run scoreboard players operation #count mtg.kg += @s mtg.tmp_gold
scoreboard players operation #count mtg.kg *= #gold_ingot mtg.kg
scoreboard players operation @s mtg.kg += #count mtg.kg
execute store result score #count mtg.kg if items entity @s hotbar.* minecraft:diamond
execute store result score #slot mtg.kg if items entity @s inventory.* minecraft:diamond
scoreboard players operation #count mtg.kg += #slot mtg.kg
execute store result score #slot mtg.kg if items entity @s weapon.offhand minecraft:diamond
scoreboard players operation #count mtg.kg += #slot mtg.kg
execute if score @s mtg.tmp_gem matches 1.. run scoreboard players operation #count mtg.kg += @s mtg.tmp_gem
scoreboard players operation #count mtg.kg *= #diamond mtg.kg
scoreboard players operation @s mtg.kg += #count mtg.kg
execute store result score #count mtg.kg if items entity @s hotbar.* minecraft:emerald
execute store result score #slot mtg.kg if items entity @s inventory.* minecraft:emerald
scoreboard players operation #count mtg.kg += #slot mtg.kg
execute store result score #slot mtg.kg if items entity @s weapon.offhand minecraft:emerald
scoreboard players operation #count mtg.kg += #slot mtg.kg
execute if score @s mtg.tmp_emerald matches 1.. run scoreboard players operation #count mtg.kg += @s mtg.tmp_emerald
scoreboard players operation #emeralds mtg.kg = #count mtg.kg
scoreboard players operation #count mtg.kg *= #emerald mtg.kg
scoreboard players operation @s mtg.kg += #count mtg.kg
scoreboard players operation #load mtg.kg = @s mtg.kg
execute if score #north mtn.backpack matches 1 if entity @s[team=mt_north] run function mtgame:burden/double_capacity
execute if score #east mtn.backpack matches 1 if entity @s[team=mt_east] run function mtgame:burden/double_capacity
scoreboard players set #tier mtg.burden 1
execute if score #load mtg.kg matches 41.. run scoreboard players set #tier mtg.burden 2
execute if score #load mtg.kg matches 81.. run scoreboard players set #tier mtg.burden 3
execute if score #load mtg.kg matches 151.. run scoreboard players set #tier mtg.burden 4
execute unless score @s mtg.burden = #tier mtg.burden run function mtgame:burden/change
execute if score #refresh mtg.kg matches 0 run function mtgame:burden/apply
execute if score @s mtg.burden matches 3.. unless predicate mtgame:burden/slowed run function mtgame:burden/apply
execute if score #emeralds mtg.kg matches 0 if entity @s[tag=mtg.carrier] run function mtgame:burden/unmark
execute if entity @s[tag=mtg.carrier] unless score @s mtn.recall matches 1.. run function mtgame:burden/glow
execute if score #emeralds mtg.kg matches 1.. unless entity @s[tag=mtg.carrier] run function mtgame:burden/mark
function mtgame:burden/hud
