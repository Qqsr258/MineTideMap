scoreboard objectives add mtn.radarX dummy
scoreboard objectives add mtn.radarZ dummy
scoreboard players set #cell_pitch mtn.sys 600
scoreboard players set #width mtn.sys 24
scoreboard players set #pair_pitch mtn.sys 1200
scoreboard players set #negative mtn.sys -1
data modify storage mtnpc:radar grid set value {"north":[18.41555,18.37185,18.32815,18.28445,18.24075,18.19705,18.15335,18.10965,18.06595,18.02225,17.97855,17.93485,17.89115,17.84745,17.80375,17.76005,17.71635,17.67265,17.62895,17.58525,17.54155,17.49785,17.45415,17.41045],"east":[109.58445,109.62815,109.67185,109.71555,109.75925,109.80295,109.84665,109.89035,109.93405,109.97775,110.02145,110.06515,110.10885,110.15255,110.19625,110.23995,110.28365,110.32735,110.37105,110.41475,110.45845,110.50215,110.54585,110.58955],"y":[79.37889,79.33519,79.29149,79.24779,79.20409,79.16039,79.11669,79.07299,79.02929,78.98559,78.94189,78.89819,78.85449,78.81079,78.76709,78.72339,78.67969,78.63599,78.59229,78.54859,78.50489]}
data modify storage mtnpc:radar icons set value ["{\"text\": \"↑\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↗\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"→\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↘\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↓\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↙\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"←\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"↖\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}", "{\"text\": \"●\", \"font\": \"minecraft:uniform\", \"color\": \"#ffdc51\"}"]
schedule function mtnpc:screen/radar/refresh 1t replace
