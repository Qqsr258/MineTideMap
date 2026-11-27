$data modify storage mtnpc:radar cells.c$(id) set value 1b
data modify storage mtnpc:radar queue append from storage mtnpc:radar cell
$scoreboard players set #c$(id) mtn.radarX 0
$scoreboard players set #c$(id) mtn.radarZ 0
