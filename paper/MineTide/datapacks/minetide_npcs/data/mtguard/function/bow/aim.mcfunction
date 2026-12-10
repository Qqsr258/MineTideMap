scoreboard players set @s mtguard.cool 8
scoreboard players set #ray mtguard.work 73
execute store result score #visible mtguard.work run function mtguard:bow/sight
execute unless score #visible mtguard.work matches 1 run return 0
scoreboard players set @s mtguard.cool 40
$function mtguard:bow/fire {post:"$(post)"}
