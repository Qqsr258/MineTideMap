scoreboard players operation @s mt.target = @a[tag=mt.hunt9,limit=1] mt.pid
scoreboard players set @s mt.mode 1
function mttide:shaft/dual/pause
tag @s add mt.dual_chasing
