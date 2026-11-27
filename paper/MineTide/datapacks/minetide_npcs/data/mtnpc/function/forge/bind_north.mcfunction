scoreboard players operation #north_owner mtn.sys = @s mtn.id
execute store result storage mtnpc:forge_tx args.id int 1 run scoreboard players get @s mtn.id
function mtnpc:forge/display_north with storage mtnpc:forge_tx args
function mtnpc:forge/refresh_north
