scoreboard players set #ref_native mtn.sys 0
advancement revoke @s only mtnpc:reflect/native
advancement grant @s only mtnpc:reflect/native
advancement revoke @s only mtnpc:reflect/native
execute if score #ref_native mtn.sys matches 1 run return 1
return 0
