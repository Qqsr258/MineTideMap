execute unless entity 547579b2-b33d-5988-9d48-6491d8b53fe2 run function mtnpc:visual/east/spawn_hammer
scoreboard players operation #east_beat mtn.sys += #east_rate mtn.sys
execute if score #east_beat mtn.sys matches 4.. run function mtnpc:visual/east/swing
execute if score #east_beat mtn.sys matches 2.. run function mtnpc:visual/east/swing
execute if score #east_left mtn.sys matches 433..480 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 0 run function mtnpc:visual/east/step_0
execute if score #east_left mtn.sys matches 433..480 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 20 run function mtnpc:visual/east/slow_0
execute if score #east_left mtn.sys matches 433..480 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 30 run function mtnpc:visual/east/fast_0
execute if score #east_left mtn.sys matches 385..432 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 1 run function mtnpc:visual/east/step_1
execute if score #east_left mtn.sys matches 385..432 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 21 run function mtnpc:visual/east/slow_1
execute if score #east_left mtn.sys matches 385..432 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 31 run function mtnpc:visual/east/fast_1
execute if score #east_left mtn.sys matches 337..384 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 2 run function mtnpc:visual/east/step_2
execute if score #east_left mtn.sys matches 337..384 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 22 run function mtnpc:visual/east/slow_2
execute if score #east_left mtn.sys matches 337..384 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 32 run function mtnpc:visual/east/fast_2
execute if score #east_left mtn.sys matches 289..336 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 3 run function mtnpc:visual/east/step_3
execute if score #east_left mtn.sys matches 289..336 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 23 run function mtnpc:visual/east/slow_3
execute if score #east_left mtn.sys matches 289..336 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 33 run function mtnpc:visual/east/fast_3
execute if score #east_left mtn.sys matches 241..288 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 4 run function mtnpc:visual/east/step_4
execute if score #east_left mtn.sys matches 241..288 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 24 run function mtnpc:visual/east/slow_4
execute if score #east_left mtn.sys matches 241..288 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 34 run function mtnpc:visual/east/fast_4
execute if score #east_left mtn.sys matches 193..240 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 5 run function mtnpc:visual/east/step_5
execute if score #east_left mtn.sys matches 193..240 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 25 run function mtnpc:visual/east/slow_5
execute if score #east_left mtn.sys matches 193..240 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 35 run function mtnpc:visual/east/fast_5
execute if score #east_left mtn.sys matches 145..192 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 6 run function mtnpc:visual/east/step_6
execute if score #east_left mtn.sys matches 145..192 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 26 run function mtnpc:visual/east/slow_6
execute if score #east_left mtn.sys matches 145..192 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 36 run function mtnpc:visual/east/fast_6
execute if score #east_left mtn.sys matches 97..144 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 7 run function mtnpc:visual/east/step_7
execute if score #east_left mtn.sys matches 97..144 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 27 run function mtnpc:visual/east/slow_7
execute if score #east_left mtn.sys matches 97..144 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 37 run function mtnpc:visual/east/fast_7
execute if score #east_left mtn.sys matches 49..96 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 8 run function mtnpc:visual/east/step_8
execute if score #east_left mtn.sys matches 49..96 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 28 run function mtnpc:visual/east/slow_8
execute if score #east_left mtn.sys matches 49..96 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 38 run function mtnpc:visual/east/fast_8
execute if score #east_left mtn.sys matches 1..48 if score #east_rate mtn.sys matches 2 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 9 run function mtnpc:visual/east/step_9
execute if score #east_left mtn.sys matches 1..48 if score #east_rate mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 29 run function mtnpc:visual/east/slow_9
execute if score #east_left mtn.sys matches 1..48 if score #east_rate mtn.sys matches 4 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 39 run function mtnpc:visual/east/fast_9
