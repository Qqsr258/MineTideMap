function mtnpc:recall/end
execute store success score #rc_paid mtn.sys run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{mt_recall:1b}] 1
execute unless score #rc_paid mtn.sys matches 1 run return 0
function mtach:journal/recall
function mtgame:kit/teleport
tellraw @s {"translate":"minetide.text.ac85b6d7cf12","fallback":"已返回己方出生点。","color":"green"}
