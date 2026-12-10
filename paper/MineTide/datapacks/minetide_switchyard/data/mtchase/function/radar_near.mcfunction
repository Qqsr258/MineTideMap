scoreboard players set #ready mt.chase 1
tag @e[type=husk,tag=mt.candidate] remove mt.candidate
execute at @a[tag=mt_ready] run tag @e[type=husk,tag=mt_tide,distance=..8] add mt.candidate
execute unless entity @e[type=husk,tag=mt.candidate,limit=1] unless score #pursuit mt.chase matches 1 run return 0
scoreboard players set #pursuit mt.chase 0
function mtchase:groups/g1
function mtchase:groups/g2
function mtchase:groups/g3
function mtchase:groups/g4
function mtchase:groups/g5
function mtchase:groups/g6
function mtchase:groups/g7
function mtchase:groups/g8
function mtchase:groups/g9
function mtchase:groups/g10
