execute if score #t mttut.s matches 500 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.4638 142.9700 26.7037 -57.05 14.05
execute if score #t mttut.s matches 501 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.4768 142.9700 26.7044 -57.03 14.07
execute if score #t mttut.s matches 501 run tp @e[tag=mttut.respawn_victim,limit=1] 276.0 139.58 32.5 92 22
execute if score #t mttut.s matches 501 run playsound minecraft:entity.player.hurt master @a[tag=mttut.watching] 276 141 32.5 0.9 0.9
execute if score #t mttut.s matches 501 run particle minecraft:damage_indicator 276.0 141.3 32.5 0.2 0.25 0.2 0.06 6 normal
execute if score #t mttut.s matches 502 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.4898 142.9700 26.7052 -57.02 14.09
execute if score #t mttut.s matches 503 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.5028 142.9700 26.7060 -57.01 14.10
execute if score #t mttut.s matches 504 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.5159 142.9700 26.7068 -57.00 14.12
execute if score #t mttut.s matches 505 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.5290 142.9700 26.7075 -57.00 14.14
execute if score #t mttut.s matches 506 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.5421 142.9700 26.7083 -57.01 14.15
execute if score #t mttut.s matches 507 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.5553 142.9700 26.7091 -57.01 14.17
execute if score #t mttut.s matches 507 run playsound minecraft:entity.player.death master @a[tag=mttut.watching] 276 141 32.5 1.0 1.0
execute if score #t mttut.s matches 507 run particle minecraft:poof 276.0 140.9 32.5 0.32 0.55 0.32 0.05 42 normal
execute if score #t mttut.s matches 507 run kill @e[tag=mttut.respawn_victim]
execute if score #t mttut.s matches 507 run summon minecraft:item 275.8 140.2 32.5 {Tags:["mttut.actor","mttut.crush_drop"],PickupDelay:32767s,Motion:[-0.04,0.14,0.0],Item:{id:"minecraft:iron_pickaxe",count:1}}
execute if score #t mttut.s matches 508 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.5684 142.9700 26.7099 -57.02 14.18
execute if score #t mttut.s matches 509 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.5816 142.9700 26.7107 -57.04 14.20
execute if score #t mttut.s matches 510 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.5948 142.9700 26.7115 -57.05 14.22
execute if score #t mttut.s matches 510 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:iron_sword",count:1},{id:"minecraft:emerald",count:3}],Pose:{RightArm:[-35f,0f,10f]}}
execute if score #t mttut.s matches 511 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.6080 142.9700 26.7123 -57.07 14.23
execute if score #t mttut.s matches 512 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.6211 142.9700 26.7131 -57.10 14.25
execute if score #t mttut.s matches 512 run tp @e[tag=mttut.cyan_hero,limit=1] 273.200 140.0 28.0 -90 0
execute if score #t mttut.s matches 512 run tp @e[tag=mttut.pursuer,limit=1] 271.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 512 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-17.5f,0f,0f],RightLeg:[17.5f,0f,0f]}}
execute if score #t mttut.s matches 513 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.6343 142.9700 26.7139 -57.12 14.26
execute if score #t mttut.s matches 513 run tp @e[tag=mttut.cyan_hero,limit=1] 273.298 140.0 28.0 -90 0
execute if score #t mttut.s matches 513 run tp @e[tag=mttut.pursuer,limit=1] 271.255 140.0 28.2 -90 0
execute if score #t mttut.s matches 513 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-2.1f,0f,0f],RightLeg:[2.1f,0f,0f]}}
execute if score #t mttut.s matches 514 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.6474 142.9700 26.7147 -57.15 14.28
execute if score #t mttut.s matches 514 run tp @e[tag=mttut.cyan_hero,limit=1] 273.397 140.0 28.0 -90 0
execute if score #t mttut.s matches 514 run tp @e[tag=mttut.pursuer,limit=1] 271.309 140.0 28.2 -90 0
execute if score #t mttut.s matches 514 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[14.0f,0f,0f],RightLeg:[-14.0f,0f,0f]}}
execute if score #t mttut.s matches 515 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.6606 142.9700 26.7155 -57.18 14.30
execute if score #t mttut.s matches 515 run tp @e[tag=mttut.cyan_hero,limit=1] 273.495 140.0 28.0 -90 0
execute if score #t mttut.s matches 515 run tp @e[tag=mttut.pursuer,limit=1] 271.364 140.0 28.2 -90 0
execute if score #t mttut.s matches 515 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[25.3f,0f,0f],RightLeg:[-25.3f,0f,0f]}}
execute if score #t mttut.s matches 516 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.6736 142.9700 26.7163 -57.22 14.31
execute if score #t mttut.s matches 516 run tp @e[tag=mttut.cyan_hero,limit=1] 273.594 140.0 28.0 -90 0
execute if score #t mttut.s matches 516 run tp @e[tag=mttut.pursuer,limit=1] 271.418 140.0 28.2 -90 0
execute if score #t mttut.s matches 516 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[27.7f,0f,0f],RightLeg:[-27.7f,0f,0f]}}
execute if score #t mttut.s matches 517 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.6867 142.9700 26.7171 -57.25 14.33
execute if score #t mttut.s matches 517 run tp @e[tag=mttut.cyan_hero,limit=1] 273.692 140.0 28.0 -90 0
execute if score #t mttut.s matches 517 run tp @e[tag=mttut.pursuer,limit=1] 271.473 140.0 28.2 -90 0
execute if score #t mttut.s matches 517 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[20.4f,0f,0f],RightLeg:[-20.4f,0f,0f]}}
execute if score #t mttut.s matches 518 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.6997 142.9700 26.7179 -57.29 14.34
execute if score #t mttut.s matches 518 run tp @e[tag=mttut.cyan_hero,limit=1] 273.791 140.0 28.0 -90 0
execute if score #t mttut.s matches 518 run tp @e[tag=mttut.pursuer,limit=1] 271.527 140.0 28.2 -90 0
execute if score #t mttut.s matches 518 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[6.0f,0f,0f],RightLeg:[-6.0f,0f,0f]}}
execute if score #t mttut.s matches 519 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.7127 142.9700 26.7187 -57.34 14.36
execute if score #t mttut.s matches 519 run tp @e[tag=mttut.cyan_hero,limit=1] 273.889 140.0 28.0 -90 0
execute if score #t mttut.s matches 519 run tp @e[tag=mttut.pursuer,limit=1] 271.582 140.0 28.2 -90 0
execute if score #t mttut.s matches 519 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-10.4f,0f,0f],RightLeg:[10.4f,0f,0f]}}
execute if score #t mttut.s matches 520 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.7256 142.9700 26.7195 -57.38 14.37
execute if score #t mttut.s matches 520 run tp @e[tag=mttut.cyan_hero,limit=1] 273.988 140.0 28.0 -90 0
execute if score #t mttut.s matches 520 run tp @e[tag=mttut.pursuer,limit=1] 271.636 140.0 28.2 -90 0
execute if score #t mttut.s matches 520 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-23.3f,0f,0f],RightLeg:[23.3f,0f,0f]}}
execute if score #t mttut.s matches 521 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.7385 142.9700 26.7203 -57.43 14.39
execute if score #t mttut.s matches 521 run tp @e[tag=mttut.cyan_hero,limit=1] 274.086 140.0 28.0 -90 0
execute if score #t mttut.s matches 521 run tp @e[tag=mttut.pursuer,limit=1] 271.691 140.0 28.2 -90 0
execute if score #t mttut.s matches 521 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-28.0f,0f,0f],RightLeg:[28.0f,0f,0f]}}
execute if score #t mttut.s matches 522 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.7513 142.9700 26.7211 -57.48 14.41
execute if score #t mttut.s matches 522 run tp @e[tag=mttut.cyan_hero,limit=1] 274.185 140.0 28.0 -90 0
execute if score #t mttut.s matches 522 run tp @e[tag=mttut.pursuer,limit=1] 271.745 140.0 28.2 -90 0
execute if score #t mttut.s matches 522 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-22.9f,0f,0f],RightLeg:[22.9f,0f,0f]}}
execute if score #t mttut.s matches 523 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.7640 142.9700 26.7219 -57.53 14.42
execute if score #t mttut.s matches 523 run tp @e[tag=mttut.cyan_hero,limit=1] 274.283 140.0 28.0 -90 0
execute if score #t mttut.s matches 523 run tp @e[tag=mttut.pursuer,limit=1] 271.800 140.0 28.2 -90 0
execute if score #t mttut.s matches 523 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-9.8f,0f,0f],RightLeg:[9.8f,0f,0f]}}
execute if score #t mttut.s matches 524 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.7767 142.9700 26.7227 -57.58 14.44
execute if score #t mttut.s matches 524 run tp @e[tag=mttut.cyan_hero,limit=1] 274.382 140.0 28.0 -90 0
execute if score #t mttut.s matches 524 run tp @e[tag=mttut.pursuer,limit=1] 271.855 140.0 28.2 -90 0
execute if score #t mttut.s matches 524 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[6.7f,0f,0f],RightLeg:[-6.7f,0f,0f]}}
execute if score #t mttut.s matches 525 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.7892 142.9700 26.7235 -57.64 14.45
execute if score #t mttut.s matches 525 run tp @e[tag=mttut.cyan_hero,limit=1] 274.480 140.0 28.0 -90 0
execute if score #t mttut.s matches 525 run tp @e[tag=mttut.pursuer,limit=1] 271.909 140.0 28.2 -90 0
execute if score #t mttut.s matches 525 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[20.9f,0f,0f],RightLeg:[-20.9f,0f,0f]}}
execute if score #t mttut.s matches 526 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.8017 142.9700 26.7243 -57.70 14.47
execute if score #t mttut.s matches 526 run tp @e[tag=mttut.cyan_hero,limit=1] 274.579 140.0 28.0 -90 0
execute if score #t mttut.s matches 526 run tp @e[tag=mttut.pursuer,limit=1] 271.964 140.0 28.2 -90 0
execute if score #t mttut.s matches 526 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[27.8f,0f,0f],RightLeg:[-27.8f,0f,0f]}}
execute if score #t mttut.s matches 527 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.8142 142.9700 26.7250 -57.75 14.48
execute if score #t mttut.s matches 527 run tp @e[tag=mttut.cyan_hero,limit=1] 274.677 140.0 28.0 -90 0
execute if score #t mttut.s matches 527 run tp @e[tag=mttut.pursuer,limit=1] 272.018 140.0 28.2 -90 0
execute if score #t mttut.s matches 527 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[25.0f,0f,0f],RightLeg:[-25.0f,0f,0f]}}
execute if score #t mttut.s matches 528 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.8265 142.9700 26.7258 -57.82 14.49
execute if score #t mttut.s matches 528 run tp @e[tag=mttut.cyan_hero,limit=1] 274.776 140.0 28.0 -90 0
execute if score #t mttut.s matches 528 run tp @e[tag=mttut.pursuer,limit=1] 272.073 140.0 28.2 -90 0
execute if score #t mttut.s matches 528 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[13.4f,0f,0f],RightLeg:[-13.4f,0f,0f]}}
execute if score #t mttut.s matches 529 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.8387 142.9700 26.7266 -57.88 14.51
execute if score #t mttut.s matches 529 run tp @e[tag=mttut.cyan_hero,limit=1] 274.874 140.0 28.0 -90 0
execute if score #t mttut.s matches 529 run tp @e[tag=mttut.pursuer,limit=1] 272.127 140.0 28.2 -90 0
execute if score #t mttut.s matches 529 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-2.8f,0f,0f],RightLeg:[2.8f,0f,0f]}}
execute if score #t mttut.s matches 530 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.8508 142.9700 26.7274 -57.94 14.52
execute if score #t mttut.s matches 530 run tp @e[tag=mttut.cyan_hero,limit=1] 274.973 140.0 28.0 -90 0
execute if score #t mttut.s matches 530 run tp @e[tag=mttut.pursuer,limit=1] 272.182 140.0 28.2 -90 0
execute if score #t mttut.s matches 530 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-18.0f,0f,0f],RightLeg:[18.0f,0f,0f]}}
execute if score #t mttut.s matches 531 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.8628 142.9700 26.7281 -58.01 14.54
execute if score #t mttut.s matches 531 run tp @e[tag=mttut.cyan_hero,limit=1] 275.071 140.0 28.0 -90 0
execute if score #t mttut.s matches 531 run tp @e[tag=mttut.pursuer,limit=1] 272.236 140.0 28.2 -90 0
execute if score #t mttut.s matches 531 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-27.0f,0f,0f],RightLeg:[27.0f,0f,0f]}}
execute if score #t mttut.s matches 532 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.8747 142.9700 26.7289 -58.07 14.55
execute if score #t mttut.s matches 532 run tp @e[tag=mttut.cyan_hero,limit=1] 275.170 140.0 28.0 -90 0
execute if score #t mttut.s matches 532 run tp @e[tag=mttut.pursuer,limit=1] 272.291 140.0 28.2 -90 0
execute if score #t mttut.s matches 532 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-26.5f,0f,0f],RightLeg:[26.5f,0f,0f]}}
execute if score #t mttut.s matches 533 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.8864 142.9700 26.7296 -58.14 14.56
execute if score #t mttut.s matches 533 run tp @e[tag=mttut.cyan_hero,limit=1] 275.268 140.0 28.0 -90 0
execute if score #t mttut.s matches 533 run tp @e[tag=mttut.pursuer,limit=1] 272.345 140.0 28.2 -90 0
execute if score #t mttut.s matches 533 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-16.8f,0f,0f],RightLeg:[16.8f,0f,0f]}}
execute if score #t mttut.s matches 534 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.8981 142.9700 26.7304 -58.21 14.58
execute if score #t mttut.s matches 534 run tp @e[tag=mttut.cyan_hero,limit=1] 275.367 140.0 28.0 -90 0
execute if score #t mttut.s matches 534 run tp @e[tag=mttut.pursuer,limit=1] 272.400 140.0 28.2 -90 0
execute if score #t mttut.s matches 534 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-1.2f,0f,0f],RightLeg:[1.2f,0f,0f]}}
execute if score #t mttut.s matches 535 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.9096 142.9700 26.7311 -58.28 14.59
execute if score #t mttut.s matches 535 run tp @e[tag=mttut.cyan_hero,limit=1] 275.465 140.0 28.0 -90 0
execute if score #t mttut.s matches 535 run tp @e[tag=mttut.pursuer,limit=1] 272.455 140.0 28.2 -90 0
execute if score #t mttut.s matches 535 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[14.8f,0f,0f],RightLeg:[-14.8f,0f,0f]}}
execute if score #t mttut.s matches 536 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.9209 142.9700 26.7318 -58.35 14.60
execute if score #t mttut.s matches 536 run tp @e[tag=mttut.cyan_hero,limit=1] 275.564 140.0 28.0 -90 0
execute if score #t mttut.s matches 536 run tp @e[tag=mttut.pursuer,limit=1] 272.509 140.0 28.2 -90 0
execute if score #t mttut.s matches 536 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[25.6f,0f,0f],RightLeg:[-25.6f,0f,0f]}}
execute if score #t mttut.s matches 537 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.9321 142.9700 26.7325 -58.42 14.62
execute if score #t mttut.s matches 537 run tp @e[tag=mttut.cyan_hero,limit=1] 275.662 140.0 28.0 -90 0
execute if score #t mttut.s matches 537 run tp @e[tag=mttut.pursuer,limit=1] 272.564 140.0 28.2 -90 0
execute if score #t mttut.s matches 537 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[27.5f,0f,0f],RightLeg:[-27.5f,0f,0f]}}
execute if score #t mttut.s matches 538 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.9432 142.9700 26.7332 -58.49 14.63
execute if score #t mttut.s matches 538 run tp @e[tag=mttut.cyan_hero,limit=1] 275.761 140.0 28.0 -90 0
execute if score #t mttut.s matches 538 run tp @e[tag=mttut.pursuer,limit=1] 272.618 140.0 28.2 -90 0
execute if score #t mttut.s matches 538 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[19.8f,0f,0f],RightLeg:[-19.8f,0f,0f]}}
execute if score #t mttut.s matches 539 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.9541 142.9700 26.7339 -58.57 14.64
execute if score #t mttut.s matches 539 run tp @e[tag=mttut.cyan_hero,limit=1] 275.859 140.0 28.0 -90 0
execute if score #t mttut.s matches 539 run tp @e[tag=mttut.pursuer,limit=1] 272.673 140.0 28.2 -90 0
execute if score #t mttut.s matches 539 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[5.1f,0f,0f],RightLeg:[-5.1f,0f,0f]}}
execute if score #t mttut.s matches 540 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.9648 142.9700 26.7346 -58.64 14.66
execute if score #t mttut.s matches 540 run tp @e[tag=mttut.cyan_hero,limit=1] 275.958 140.0 28.0 -90 0
execute if score #t mttut.s matches 540 run tp @e[tag=mttut.pursuer,limit=1] 272.727 140.0 28.2 -90 0
execute if score #t mttut.s matches 540 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-11.3f,0f,0f],RightLeg:[11.3f,0f,0f]}}
execute if score #t mttut.s matches 541 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.9754 142.9700 26.7353 -58.71 14.67
execute if score #t mttut.s matches 541 run tp @e[tag=mttut.cyan_hero,limit=1] 276.056 140.0 28.0 -90 0
execute if score #t mttut.s matches 541 run tp @e[tag=mttut.pursuer,limit=1] 272.782 140.0 28.2 -90 0
execute if score #t mttut.s matches 541 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-23.8f,0f,0f],RightLeg:[23.8f,0f,0f]}}
execute if score #t mttut.s matches 542 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.9858 142.9700 26.7360 -58.79 14.68
execute if score #t mttut.s matches 542 run tp @e[tag=mttut.cyan_hero,limit=1] 276.155 140.0 28.0 -90 0
execute if score #t mttut.s matches 542 run tp @e[tag=mttut.pursuer,limit=1] 272.836 140.0 28.2 -90 0
execute if score #t mttut.s matches 542 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-28.0f,0f,0f],RightLeg:[28.0f,0f,0f]}}
execute if score #t mttut.s matches 543 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 268.9961 142.9700 26.7367 -58.86 14.69
execute if score #t mttut.s matches 543 run tp @e[tag=mttut.cyan_hero,limit=1] 276.253 140.0 28.0 -90 0
execute if score #t mttut.s matches 543 run tp @e[tag=mttut.pursuer,limit=1] 272.891 140.0 28.2 -90 0
execute if score #t mttut.s matches 543 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-22.4f,0f,0f],RightLeg:[22.4f,0f,0f]}}
execute if score #t mttut.s matches 544 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0061 142.9700 26.7373 -58.93 14.70
execute if score #t mttut.s matches 544 run tp @e[tag=mttut.cyan_hero,limit=1] 276.352 140.0 28.0 -90 0
execute if score #t mttut.s matches 544 run tp @e[tag=mttut.pursuer,limit=1] 272.945 140.0 28.2 -90 0
execute if score #t mttut.s matches 544 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-9.0f,0f,0f],RightLeg:[9.0f,0f,0f]}}
execute if score #t mttut.s matches 545 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0160 142.9700 26.7379 -59.01 14.71
execute if score #t mttut.s matches 545 run tp @e[tag=mttut.cyan_hero,limit=1] 276.450 140.0 28.0 -90 0
execute if score #t mttut.s matches 545 run tp @e[tag=mttut.pursuer,limit=1] 273.000 140.0 28.2 -90 0
execute if score #t mttut.s matches 545 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[7.6f,0f,0f],RightLeg:[-7.6f,0f,0f]}}
execute if score #t mttut.s matches 546 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0257 142.9700 26.7386 -59.08 14.72
execute if score #t mttut.s matches 546 run tp @e[tag=mttut.cyan_hero,limit=1] 276.548 140.0 28.0 -90 0
execute if score #t mttut.s matches 546 run tp @e[tag=mttut.pursuer,limit=1] 273.055 140.0 28.2 -90 0
execute if score #t mttut.s matches 546 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[21.5f,0f,0f],RightLeg:[-21.5f,0f,0f]}}
execute if score #t mttut.s matches 547 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0351 142.9700 26.7392 -59.15 14.73
execute if score #t mttut.s matches 547 run tp @e[tag=mttut.cyan_hero,limit=1] 276.647 140.0 28.0 -90 0
execute if score #t mttut.s matches 547 run tp @e[tag=mttut.pursuer,limit=1] 273.109 140.0 28.2 -90 0
execute if score #t mttut.s matches 547 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[27.9f,0f,0f],RightLeg:[-27.9f,0f,0f]}}
execute if score #t mttut.s matches 548 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0444 142.9700 26.7398 -59.23 14.75
execute if score #t mttut.s matches 548 run tp @e[tag=mttut.cyan_hero,limit=1] 276.745 140.0 28.0 -90 0
execute if score #t mttut.s matches 548 run tp @e[tag=mttut.pursuer,limit=1] 273.164 140.0 28.2 -90 0
execute if score #t mttut.s matches 548 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[24.5f,0f,0f],RightLeg:[-24.5f,0f,0f]}}
execute if score #t mttut.s matches 549 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0534 142.9700 26.7404 -59.30 14.76
execute if score #t mttut.s matches 549 run tp @e[tag=mttut.cyan_hero,limit=1] 276.844 140.0 28.0 -90 0
execute if score #t mttut.s matches 549 run tp @e[tag=mttut.pursuer,limit=1] 273.218 140.0 28.2 -90 0
execute if score #t mttut.s matches 549 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[12.6f,0f,0f],RightLeg:[-12.6f,0f,0f]}}
execute if score #t mttut.s matches 550 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0623 142.9700 26.7409 -59.37 14.77
execute if score #t mttut.s matches 550 run tp @e[tag=mttut.cyan_hero,limit=1] 276.942 140.0 28.0 -90 0
execute if score #t mttut.s matches 550 run tp @e[tag=mttut.pursuer,limit=1] 273.273 140.0 28.2 -90 0
execute if score #t mttut.s matches 550 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-3.7f,0f,0f],RightLeg:[3.7f,0f,0f]}}
execute if score #t mttut.s matches 551 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0709 142.9700 26.7415 -59.44 14.77
execute if score #t mttut.s matches 551 run tp @e[tag=mttut.cyan_hero,limit=1] 277.041 140.0 28.0 -90 0
execute if score #t mttut.s matches 551 run tp @e[tag=mttut.pursuer,limit=1] 273.327 140.0 28.2 -90 0
execute if score #t mttut.s matches 551 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-18.7f,0f,0f],RightLeg:[18.7f,0f,0f]}}
execute if score #t mttut.s matches 552 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0793 142.9700 26.7421 -59.51 14.78
execute if score #t mttut.s matches 552 run tp @e[tag=mttut.cyan_hero,limit=1] 277.139 140.0 28.0 -90 0
execute if score #t mttut.s matches 552 run tp @e[tag=mttut.pursuer,limit=1] 273.382 140.0 28.2 -90 0
execute if score #t mttut.s matches 552 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-27.2f,0f,0f],RightLeg:[27.2f,0f,0f]}}
execute if score #t mttut.s matches 553 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0874 142.9700 26.7426 -59.58 14.79
execute if score #t mttut.s matches 553 run tp @e[tag=mttut.cyan_hero,limit=1] 277.238 140.0 28.0 -90 0
execute if score #t mttut.s matches 553 run tp @e[tag=mttut.pursuer,limit=1] 273.436 140.0 28.2 -90 0
execute if score #t mttut.s matches 553 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-26.2f,0f,0f],RightLeg:[26.2f,0f,0f]}}
execute if score #t mttut.s matches 554 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.0954 142.9700 26.7431 -59.65 14.80
execute if score #t mttut.s matches 554 run tp @e[tag=mttut.cyan_hero,limit=1] 277.336 140.0 28.0 -90 0
execute if score #t mttut.s matches 554 run tp @e[tag=mttut.pursuer,limit=1] 273.491 140.0 28.2 -90 0
execute if score #t mttut.s matches 554 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-16.0f,0f,0f],RightLeg:[16.0f,0f,0f]}}
execute if score #t mttut.s matches 555 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1030 142.9700 26.7436 -59.72 14.81
execute if score #t mttut.s matches 555 run tp @e[tag=mttut.cyan_hero,limit=1] 277.435 140.0 28.0 -90 0
execute if score #t mttut.s matches 555 run tp @e[tag=mttut.pursuer,limit=1] 273.545 140.0 28.2 -90 0
execute if score #t mttut.s matches 555 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-0.2f,0f,0f],RightLeg:[0.2f,0f,0f]}}
execute if score #t mttut.s matches 556 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1105 142.9700 26.7441 -59.78 14.82
execute if score #t mttut.s matches 556 run tp @e[tag=mttut.cyan_hero,limit=1] 277.533 140.0 28.0 -90 0
execute if score #t mttut.s matches 556 run tp @e[tag=mttut.pursuer,limit=1] 273.600 140.0 28.2 -90 0
execute if score #t mttut.s matches 556 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[15.6f,0f,0f],RightLeg:[-15.6f,0f,0f]}}
execute if score #t mttut.s matches 557 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1176 142.9700 26.7446 -59.84 14.83
execute if score #t mttut.s matches 557 run tp @e[tag=mttut.cyan_hero,limit=1] 277.632 140.0 28.0 -90 0
execute if score #t mttut.s matches 557 run tp @e[tag=mttut.pursuer,limit=1] 273.655 140.0 28.2 -90 0
execute if score #t mttut.s matches 557 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[26.0f,0f,0f],RightLeg:[-26.0f,0f,0f]}}
execute if score #t mttut.s matches 558 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1245 142.9700 26.7450 -59.91 14.83
execute if score #t mttut.s matches 558 run tp @e[tag=mttut.cyan_hero,limit=1] 277.730 140.0 28.0 -90 0
execute if score #t mttut.s matches 558 run tp @e[tag=mttut.pursuer,limit=1] 273.709 140.0 28.2 -90 0
execute if score #t mttut.s matches 558 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[27.3f,0f,0f],RightLeg:[-27.3f,0f,0f]}}
execute if score #t mttut.s matches 559 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1312 142.9700 26.7455 -59.97 14.84
execute if score #t mttut.s matches 559 run tp @e[tag=mttut.cyan_hero,limit=1] 277.829 140.0 28.0 -90 0
execute if score #t mttut.s matches 559 run tp @e[tag=mttut.pursuer,limit=1] 273.764 140.0 28.2 -90 0
execute if score #t mttut.s matches 559 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[19.1f,0f,0f],RightLeg:[-19.1f,0f,0f]}}
execute if score #t mttut.s matches 560 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1376 142.9700 26.7459 -60.03 14.85
execute if score #t mttut.s matches 560 run tp @e[tag=mttut.cyan_hero,limit=1] 277.927 140.0 28.0 -90 0
execute if score #t mttut.s matches 560 run tp @e[tag=mttut.pursuer,limit=1] 273.818 140.0 28.2 -90 0
execute if score #t mttut.s matches 560 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[4.2f,0f,0f],RightLeg:[-4.2f,0f,0f]}}
execute if score #t mttut.s matches 561 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1437 142.9700 26.7463 -60.08 14.85
execute if score #t mttut.s matches 561 run tp @e[tag=mttut.cyan_hero,limit=1] 278.026 140.0 28.0 -90 0
execute if score #t mttut.s matches 561 run tp @e[tag=mttut.pursuer,limit=1] 273.873 140.0 28.2 -90 0
execute if score #t mttut.s matches 561 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-12.2f,0f,0f],RightLeg:[12.2f,0f,0f]}}
execute if score #t mttut.s matches 562 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1495 142.9700 26.7467 -60.14 14.86
execute if score #t mttut.s matches 562 run tp @e[tag=mttut.cyan_hero,limit=1] 278.124 140.0 28.0 -90 0
execute if score #t mttut.s matches 562 run tp @e[tag=mttut.pursuer,limit=1] 273.927 140.0 28.2 -90 0
execute if score #t mttut.s matches 562 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-24.3f,0f,0f],RightLeg:[24.3f,0f,0f]}}
execute if score #t mttut.s matches 563 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1550 142.9700 26.7470 -60.19 14.87
execute if score #t mttut.s matches 563 run tp @e[tag=mttut.cyan_hero,limit=1] 278.223 140.0 28.0 -90 0
execute if score #t mttut.s matches 563 run tp @e[tag=mttut.pursuer,limit=1] 273.982 140.0 28.2 -90 0
execute if score #t mttut.s matches 563 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-27.9f,0f,0f],RightLeg:[27.9f,0f,0f]}}
execute if score #t mttut.s matches 564 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1603 142.9700 26.7474 -60.24 14.87
execute if score #t mttut.s matches 564 run tp @e[tag=mttut.cyan_hero,limit=1] 278.321 140.0 28.0 -90 0
execute if score #t mttut.s matches 564 run tp @e[tag=mttut.pursuer,limit=1] 274.036 140.0 28.2 -90 0
execute if score #t mttut.s matches 564 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-21.8f,0f,0f],RightLeg:[21.8f,0f,0f]}}
execute if score #t mttut.s matches 565 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1652 142.9700 26.7477 -60.29 14.88
execute if score #t mttut.s matches 565 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 565 run tp @e[tag=mttut.pursuer,limit=1] 274.091 140.0 28.2 -90 0
execute if score #t mttut.s matches 565 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[-8.1f,0f,0f],RightLeg:[8.1f,0f,0f]}}
execute if score #t mttut.s matches 566 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1698 142.9700 26.7480 -60.33 14.88
execute if score #t mttut.s matches 566 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 566 run tp @e[tag=mttut.pursuer,limit=1] 274.145 140.0 28.2 -90 0
execute if score #t mttut.s matches 566 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[8.5f,0f,0f],RightLeg:[-8.5f,0f,0f]}}
execute if score #t mttut.s matches 567 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1742 142.9700 26.7483 -60.38 14.89
execute if score #t mttut.s matches 567 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 567 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 567 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 568 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1782 142.9700 26.7486 -60.42 14.89
execute if score #t mttut.s matches 568 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 568 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 568 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 569 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1819 142.9700 26.7488 -60.45 14.89
execute if score #t mttut.s matches 569 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 569 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 569 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 570 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1853 142.9700 26.7490 -60.49 14.90
execute if score #t mttut.s matches 570 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 570 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 570 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 571 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1883 142.9700 26.7492 -60.52 14.90
execute if score #t mttut.s matches 571 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 571 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 571 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 572 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1910 142.9700 26.7494 -60.55 14.90
execute if score #t mttut.s matches 572 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 572 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 572 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 573 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1933 142.9700 26.7496 -60.57 14.91
execute if score #t mttut.s matches 573 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 573 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 573 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 574 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1954 142.9700 26.7497 -60.59 14.91
execute if score #t mttut.s matches 574 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 574 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 574 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 575 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1970 142.9700 26.7498 -60.61 14.91
execute if score #t mttut.s matches 575 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 575 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 575 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 576 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1983 142.9700 26.7499 -60.62 14.91
execute if score #t mttut.s matches 576 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 576 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 576 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 577 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1992 142.9700 26.7499 -60.63 14.91
execute if score #t mttut.s matches 577 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 577 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 577 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 578 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.1998 142.9700 26.7500 -60.64 14.91
execute if score #t mttut.s matches 578 run tp @e[tag=mttut.cyan_hero,limit=1] 278.400 140.0 28.0 -90 0
execute if score #t mttut.s matches 578 run tp @e[tag=mttut.pursuer,limit=1] 274.200 140.0 28.2 -90 0
execute if score #t mttut.s matches 578 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0.0f,0f,0f],RightLeg:[-0.0f,0f,0f]}}
execute if score #t mttut.s matches 579 run data modify entity bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 teleport_duration set value 0
execute if score #t mttut.s matches 579 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 269.2000 142.9700 26.7500 -60.64 14.91
execute if score #t mttut.s matches 580 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.4000 142.9700 27.1500 89.60 16.99
execute if score #t mttut.s matches 580 run execute as @a[tag=mttut.watching] run function mttut:player/relatch
execute if score #t mttut.s matches 581 run data modify entity bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 teleport_duration set value 2
execute if score #t mttut.s matches 581 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3998 142.9700 27.1499 89.61 16.99
execute if score #t mttut.s matches 582 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3991 142.9701 27.1498 89.62 16.98
execute if score #t mttut.s matches 582 run execute as @a[tag=mttut.watching] run function mttut:player/relatch
execute if score #t mttut.s matches 582 run tp @e[tag=mttut.cyan_hero,limit=1] 278.0 140.0 26.8 175 -6
execute if score #t mttut.s matches 582 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:tripwire_hook",count:1,components:{"minecraft:enchantment_glint_override":true}},{id:"minecraft:emerald",count:3}],Pose:{RightArm:[-52f,-8f,8f],LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}
execute if score #t mttut.s matches 583 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3980 142.9702 27.1495 89.64 16.98
execute if score #t mttut.s matches 584 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3964 142.9704 27.1492 89.67 16.96
execute if score #t mttut.s matches 585 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3945 142.9706 27.1487 89.71 16.95
execute if score #t mttut.s matches 585 run execute as @a[tag=mttut.watching] run function mttut:player/relatch
execute if score #t mttut.s matches 586 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3921 142.9709 27.1482 89.76 16.93
execute if score #t mttut.s matches 587 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3893 142.9712 27.1475 89.82 16.91
execute if score #t mttut.s matches 588 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3861 142.9716 27.1468 89.88 16.89
execute if score #t mttut.s matches 588 run title @a[tag=mttut.watching] times 4 84 8
execute if score #t mttut.s matches 588 run title @a[tag=mttut.watching] subtitle {"text":"手持道具「矿闸拉杆」右键磁石面板可秒切锁闸，把追兵堵在门外","color":"yellow"}
execute if score #t mttut.s matches 588 run title @a[tag=mttut.watching] title {"text":""}
execute if score #t mttut.s matches 589 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3826 142.9720 27.1460 89.95 16.87
execute if score #t mttut.s matches 590 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3787 142.9724 27.1451 90.03 16.84
execute if score #t mttut.s matches 591 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3744 142.9729 27.1442 90.11 16.81
execute if score #t mttut.s matches 592 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3698 142.9734 27.1431 90.20 16.78
execute if score #t mttut.s matches 593 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3648 142.9740 27.1420 90.29 16.75
execute if score #t mttut.s matches 594 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3595 142.9746 27.1408 90.40 16.71
execute if score #t mttut.s matches 595 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3539 142.9752 27.1396 90.50 16.67
execute if score #t mttut.s matches 596 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3479 142.9759 27.1383 90.61 16.64
execute if score #t mttut.s matches 596 run execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{RightArm:[-72f,-4f,6f]}}
execute if score #t mttut.s matches 597 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3417 142.9765 27.1369 90.73 16.60
execute if score #t mttut.s matches 598 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3352 142.9773 27.1355 90.85 16.55
execute if score #t mttut.s matches 599 run tp bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 282.3284 142.9780 27.1340 90.97 16.51
