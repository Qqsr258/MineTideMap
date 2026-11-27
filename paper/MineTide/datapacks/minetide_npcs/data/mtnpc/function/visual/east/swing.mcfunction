scoreboard players remove #east_beat mtn.sys 2
scoreboard players add 547579b2-b33d-5988-9d48-6491d8b53fe2 mtn.sys 1
execute if score 547579b2-b33d-5988-9d48-6491d8b53fe2 mtn.sys matches 1 run function mtnpc:visual/east/raise
execute if score 547579b2-b33d-5988-9d48-6491d8b53fe2 mtn.sys matches 9 run function mtnpc:visual/east/strike
execute if score 547579b2-b33d-5988-9d48-6491d8b53fe2 mtn.sys matches 12 run function mtnpc:visual/east/rebound
execute if score 547579b2-b33d-5988-9d48-6491d8b53fe2 mtn.sys matches 16.. run scoreboard players set 547579b2-b33d-5988-9d48-6491d8b53fe2 mtn.sys 0
