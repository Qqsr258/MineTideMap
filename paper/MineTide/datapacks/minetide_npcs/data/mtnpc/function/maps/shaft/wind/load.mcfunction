scoreboard objectives add mtn.wind_used minecraft.used:minecraft.wind_charge
function mtgate:shaft/wind_targets
data modify storage mtnpc:wind flying set value []
scoreboard players set #service mtn.wind_used 0
scoreboard players set #awake mtn.wind_used 1
