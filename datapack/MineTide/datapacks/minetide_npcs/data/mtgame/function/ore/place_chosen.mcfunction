$setblock ~ ~ ~ $(block)
$execute unless block ~ ~ ~ $(block) run return 0
$scoreboard players set $(node) mt.ore.idle 0
$scoreboard players set $(node) mt.ore -1
