execute unless block ~-0.3999 ~ ~-0.2999 #mtguard:body_clear run return run function mtguard:nav/blocked
execute unless block ~-0.3999 ~1 ~-0.2999 #mtguard:body_clear run return run function mtguard:nav/blocked
execute unless block ~-0.3999 ~ ~0.2999 #mtguard:body_clear run return run function mtguard:nav/blocked
execute unless block ~-0.3999 ~1 ~0.2999 #mtguard:body_clear run return run function mtguard:nav/blocked
execute if score @s mtguard.pace matches 1 unless block ~-0.1 ~-1 ~ #mtguard:body_clear run return run function mtguard:nav/blocked
tp @s ~-0.1 ~ ~ 90 0
execute if score @s mtguard.pace matches 1 at @s run tp @s ~ ~-1 ~
