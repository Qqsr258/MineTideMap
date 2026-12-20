$execute positioned $(x) $(y) $(z) unless data storage mtnpc:wind flying[{id:$(source)}] unless entity @s[distance=..4,scores={mtn.wind_used=1..}] run return 0
$execute positioned $(x) $(y) $(z) if entity @e[distance=..3,nbt={UUID:$(source)},type=!minecraft:wind_charge] run return 0
scoreboard players set #wind_far mtg.sys 0
$execute if data storage mtach:gate distant[{id:$(source)}] run scoreboard players set #wind_far mtg.sys 1
scoreboard players set #wind_journal mtg.sys 1
$execute positioned $(x) $(y) $(z) run function mtnpc:wind/switch with storage mtnpc:wind_targets blocks."$(x) $(y) $(z)"
scoreboard players set #wind_far mtg.sys 0
scoreboard players set #wind_journal mtg.sys 0
