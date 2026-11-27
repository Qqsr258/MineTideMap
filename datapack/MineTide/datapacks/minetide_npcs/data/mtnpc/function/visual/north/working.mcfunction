execute unless entity b4fee227-0495-5317-8aeb-f783d0e1673f run function mtnpc:visual/north/spawn_hammer
scoreboard players operation #north_beat mtn.sys += #north_rate mtn.sys
execute if score #north_beat mtn.sys matches 4.. run function mtnpc:visual/north/swing
execute if score #north_beat mtn.sys matches 2.. run function mtnpc:visual/north/swing
execute if score #north_left mtn.sys matches 433..480 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 0 run function mtnpc:visual/north/step_0
execute if score #north_left mtn.sys matches 433..480 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 20 run function mtnpc:visual/north/slow_0
execute if score #north_left mtn.sys matches 433..480 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 30 run function mtnpc:visual/north/fast_0
execute if score #north_left mtn.sys matches 385..432 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 1 run function mtnpc:visual/north/step_1
execute if score #north_left mtn.sys matches 385..432 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 21 run function mtnpc:visual/north/slow_1
execute if score #north_left mtn.sys matches 385..432 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 31 run function mtnpc:visual/north/fast_1
execute if score #north_left mtn.sys matches 337..384 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 2 run function mtnpc:visual/north/step_2
execute if score #north_left mtn.sys matches 337..384 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 22 run function mtnpc:visual/north/slow_2
execute if score #north_left mtn.sys matches 337..384 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 32 run function mtnpc:visual/north/fast_2
execute if score #north_left mtn.sys matches 289..336 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 3 run function mtnpc:visual/north/step_3
execute if score #north_left mtn.sys matches 289..336 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 23 run function mtnpc:visual/north/slow_3
execute if score #north_left mtn.sys matches 289..336 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 33 run function mtnpc:visual/north/fast_3
execute if score #north_left mtn.sys matches 241..288 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 4 run function mtnpc:visual/north/step_4
execute if score #north_left mtn.sys matches 241..288 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 24 run function mtnpc:visual/north/slow_4
execute if score #north_left mtn.sys matches 241..288 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 34 run function mtnpc:visual/north/fast_4
execute if score #north_left mtn.sys matches 193..240 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 5 run function mtnpc:visual/north/step_5
execute if score #north_left mtn.sys matches 193..240 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 25 run function mtnpc:visual/north/slow_5
execute if score #north_left mtn.sys matches 193..240 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 35 run function mtnpc:visual/north/fast_5
execute if score #north_left mtn.sys matches 145..192 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 6 run function mtnpc:visual/north/step_6
execute if score #north_left mtn.sys matches 145..192 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 26 run function mtnpc:visual/north/slow_6
execute if score #north_left mtn.sys matches 145..192 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 36 run function mtnpc:visual/north/fast_6
execute if score #north_left mtn.sys matches 97..144 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 7 run function mtnpc:visual/north/step_7
execute if score #north_left mtn.sys matches 97..144 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 27 run function mtnpc:visual/north/slow_7
execute if score #north_left mtn.sys matches 97..144 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 37 run function mtnpc:visual/north/fast_7
execute if score #north_left mtn.sys matches 49..96 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 8 run function mtnpc:visual/north/step_8
execute if score #north_left mtn.sys matches 49..96 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 28 run function mtnpc:visual/north/slow_8
execute if score #north_left mtn.sys matches 49..96 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 38 run function mtnpc:visual/north/fast_8
execute if score #north_left mtn.sys matches 1..48 if score #north_rate mtn.sys matches 2 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 9 run function mtnpc:visual/north/step_9
execute if score #north_left mtn.sys matches 1..48 if score #north_rate mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 29 run function mtnpc:visual/north/slow_9
execute if score #north_left mtn.sys matches 1..48 if score #north_rate mtn.sys matches 4 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 39 run function mtnpc:visual/north/fast_9
