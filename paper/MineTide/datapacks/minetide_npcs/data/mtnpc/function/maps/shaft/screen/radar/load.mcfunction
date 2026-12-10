scoreboard objectives add mtn.radarX dummy
scoreboard objectives add mtn.radarZ dummy
scoreboard players set #cell_pitch mtn.sys 400
scoreboard players set #width mtn.sys 24
scoreboard players set #pair_pitch mtn.sys 800
scoreboard players set #negative mtn.sys -1
data modify storage mtnpc:radar grid set value {"north":[45.91505,45.87135,45.82765,45.78395,45.74025,45.69655,45.65285,45.60915,45.56545,45.52175,45.47805,45.43435,45.39065,45.34695,45.30325,45.25955,45.21585,45.17215,45.12845,45.08475,45.04105,44.99735,44.95365,44.90995],"east":[88.91505,88.87135,88.82765,88.78395,88.74025,88.69655,88.65285,88.60915,88.56545,88.52175,88.47805,88.43435,88.39065,88.34695,88.30325,88.25955,88.21585,88.17215,88.12845,88.08475,88.04105,87.99735,87.95365,87.90995],"y":[81.37889,81.33519,81.29149,81.2478,81.2041,81.1604,81.1167,81.073,81.0293,80.9856,80.9419,80.8982,80.8545,80.81079,80.76709,80.7234,80.6797,80.636,80.5923,80.5486,80.5049]}
data modify storage mtnpc:radar icons set value ["{\"text\": \"↑\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↗\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"→\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↘\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↓\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↙\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"←\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↖\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"●\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}"]
schedule function mtnpc:screen/radar/refresh 1t replace
