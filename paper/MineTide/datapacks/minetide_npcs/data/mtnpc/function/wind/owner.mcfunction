$execute if data storage mtnpc:wind processed[{id:$(source)}] run return 0
$data modify storage mtnpc:wind processed append value {id:$(source)}
data modify storage mtnpc:wind hit.x set from storage mtnpc:wind hit.pos[0]
data modify storage mtnpc:wind hit.y set from storage mtnpc:wind hit.pos[1]
data modify storage mtnpc:wind hit.z set from storage mtnpc:wind hit.pos[2]
$execute as @a[tag=mtg.play,gamemode=!spectator,nbt={UUID:$(projectile_owner)}] run function mtnpc:wind/impact with storage mtnpc:wind hit
