# Deliver one unit at a time so a partly full inventory keeps exactly the units that fit.
$function mttide:loot/$(item)
scoreboard players remove #drop_left mt.vec 1
$execute if score #drop_left mt.vec matches 1.. run function mttide:loot/give_stack {item:"$(item)"}
