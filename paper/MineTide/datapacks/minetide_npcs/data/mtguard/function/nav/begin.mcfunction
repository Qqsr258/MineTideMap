$execute store result score #clear mtguard.work run function mtguard:clear/$(hop)
execute unless score #clear mtguard.work matches 1 run return 0
$execute store result score @s mtguard.node run data get storage mtguard:nav $(post).edges.n$(from).$(hop)
$function mtguard:hop/$(hop)
