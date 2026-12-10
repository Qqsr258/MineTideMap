# Resolve this online player's persistent leaderboard record on login or reload.
data modify storage mtach:pvp uuid.a set from entity @s UUID[0]
data modify storage mtach:pvp uuid.b set from entity @s UUID[1]
data modify storage mtach:pvp uuid.c set from entity @s UUID[2]
data modify storage mtach:pvp uuid.d set from entity @s UUID[3]
function mtach:pvp/win_lookup with storage mtach:pvp uuid
