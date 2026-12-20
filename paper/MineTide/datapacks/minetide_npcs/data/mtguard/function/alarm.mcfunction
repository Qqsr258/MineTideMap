function mtach:journal/rich
execute unless score @s mtguard.id matches 1.. run function mtguard:identify
$scoreboard players set @s mtguard.l$(post) $(limit)
$scoreboard players set @s mtguard.$(post) 300
