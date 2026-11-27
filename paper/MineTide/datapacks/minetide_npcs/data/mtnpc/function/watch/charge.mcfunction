execute unless entity 9809e5f1-83f4-507e-baaf-2ef6f63222ad run function mtnpc:watch/spawn_bar
scoreboard players operation #cd_seconds mtn.sys = #sonic_cd mtn.sys
scoreboard players add #cd_seconds mtn.sys 19
scoreboard players operation #cd_seconds mtn.sys /= #watch_second mtn.sys
execute if score 9809e5f1-83f4-507e-baaf-2ef6f63222ad mtn.sys = #anger mtn.sys if score #cd_shown mtn.sys = #cd_seconds mtn.sys run return 0
scoreboard players operation #cd_shown mtn.sys = #cd_seconds mtn.sys
execute if score #cd_seconds mtn.sys matches 0 run data modify storage mtnpc:watch gauge.cooldown set value "0 s  □□□□□"
execute if score #cd_seconds mtn.sys matches 1 run data modify storage mtnpc:watch gauge.cooldown set value "1 s  ■□□□□"
execute if score #cd_seconds mtn.sys matches 2 run data modify storage mtnpc:watch gauge.cooldown set value "2 s  ■■□□□"
execute if score #cd_seconds mtn.sys matches 3 run data modify storage mtnpc:watch gauge.cooldown set value "3 s  ■■■□□"
execute if score #cd_seconds mtn.sys matches 4 run data modify storage mtnpc:watch gauge.cooldown set value "4 s  ■■■■□"
execute if score #cd_seconds mtn.sys matches 5 run data modify storage mtnpc:watch gauge.cooldown set value "5 s  ■■■■■"
execute store result storage mtnpc:watch gauge.anger int 1 run scoreboard players get #anger mtn.sys
execute if score #anger mtn.sys matches 0..29 run function mtnpc:watch/frame_0 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 30..59 run function mtnpc:watch/frame_1 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 60..89 run function mtnpc:watch/frame_2 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 90..119 run function mtnpc:watch/frame_3 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 120..149 run function mtnpc:watch/frame_4 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 150..179 run function mtnpc:watch/frame_5 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 180..209 run function mtnpc:watch/frame_6 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 210..239 run function mtnpc:watch/frame_7 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 240..269 run function mtnpc:watch/frame_8 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 270..299 run function mtnpc:watch/frame_9 with storage mtnpc:watch gauge
execute if score #anger mtn.sys matches 300..300 run function mtnpc:watch/frame_10 with storage mtnpc:watch gauge
scoreboard players operation 9809e5f1-83f4-507e-baaf-2ef6f63222ad mtn.sys = #anger mtn.sys
