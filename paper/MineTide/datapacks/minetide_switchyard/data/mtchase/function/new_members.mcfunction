scoreboard players operation #last_sent mt.chase = #sent mt.wave
execute if score #life1 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=1}] run function mtchase:groups/inherit1
execute if score #life2 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=2}] run function mtchase:groups/inherit2
execute if score #life3 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=3}] run function mtchase:groups/inherit3
execute if score #life4 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=4}] run function mtchase:groups/inherit4
execute if score #life5 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=5}] run function mtchase:groups/inherit5
execute if score #life6 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=6}] run function mtchase:groups/inherit6
execute if score #life7 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=7}] run function mtchase:groups/inherit7
execute if score #life8 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=8}] run function mtchase:groups/inherit8
execute if score #life9 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=9}] run function mtchase:groups/inherit9
execute if score #life10 mt.chase matches 1.. as @e[type=husk,tag=mt_tide,tag=!mt.dual_chasing,scores={mt.squad=10}] run function mtchase:groups/inherit10
