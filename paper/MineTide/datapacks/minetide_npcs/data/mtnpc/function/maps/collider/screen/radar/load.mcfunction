scoreboard objectives add mtn.radarX dummy
scoreboard objectives add mtn.radarZ dummy
scoreboard players set #cell_pitch mtn.sys 600
scoreboard players set #width mtn.sys 24
scoreboard players set #pair_pitch mtn.sys 1200
scoreboard players set #negative mtn.sys -1
data modify storage mtnpc:radar grid set value {"north":[61.58445,61.62815,61.67185,61.71555,61.75925,61.80295,61.84665,61.89035,61.93405,61.97775,62.02145,62.06515,62.10885,62.15255,62.19625,62.23995,62.28365,62.32735,62.37105,62.41475,62.45845,62.50215,62.54585,62.58955],"east":[65.41555,65.37185,65.32815,65.28445,65.24075,65.19705,65.15335,65.10965,65.06595,65.02225,64.97855,64.93485,64.89115,64.84745,64.80375,64.76005,64.71635,64.67265,64.62895,64.58525,64.54155,64.49785,64.45415,64.41045],"y":[78.37889,78.33519,78.29149,78.24779,78.20409,78.16039,78.11669,78.07299,78.02929,77.98559,77.94189,77.89819,77.85449,77.81079,77.76709,77.72339,77.67969,77.63599,77.59229,77.54859,77.50489]}
data modify storage mtnpc:radar icons set value ["{\"text\": \"↑\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↗\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"→\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↘\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↓\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↙\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"←\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↖\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"●\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}"]
schedule function mtnpc:screen/radar/refresh 1t replace
