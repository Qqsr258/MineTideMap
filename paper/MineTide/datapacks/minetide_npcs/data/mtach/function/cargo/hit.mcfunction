advancement revoke @s only mtach:cargo/hit
execute if entity @s[advancements={mtach:precious_cargo=true}] run return 0
execute unless function mtach:player/ensure_round run return 0
advancement grant @s only mtach:cargo/mark
advancement revoke @s only mtach:cargo/mark
