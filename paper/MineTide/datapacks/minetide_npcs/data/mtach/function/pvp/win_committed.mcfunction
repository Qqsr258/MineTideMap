# The UUID comes from the just-committed winning roster entry. Offline winners catch up on login.
scoreboard players operation #saved_wins mtg.rank = #wins mtg.rank
$execute as @a[nbt={UUID:$(uuid)},limit=1] run function mtach:pvp/win_awards
