data modify storage mtnpc:wind hit set from entity @s listener.selector.event
data modify entity @s listener set value {selector:{tick:-1L},event_delay:0}
execute unless data storage mtnpc:wind hit{game_event:"minecraft:projectile_land"} run return 0
execute unless data storage mtnpc:wind hit.projectile_owner run return 0
function mtnpc:wind/owner with storage mtnpc:wind hit
