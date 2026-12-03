$execute positioned $(x) $(y) $(z) unless data storage mtnpc:wind flying[{id:$(source)}] unless entity @s[distance=..4,scores={mtn.wind_used=1..}] run return 0
$execute positioned $(x) $(y) $(z) if entity @e[distance=..3,nbt={UUID:$(source)},type=!minecraft:wind_charge] run return 0
$execute positioned $(x) $(y) $(z) run function mtnpc:wind/switch with storage mtnpc:wind_targets blocks."$(x) $(y) $(z)"
