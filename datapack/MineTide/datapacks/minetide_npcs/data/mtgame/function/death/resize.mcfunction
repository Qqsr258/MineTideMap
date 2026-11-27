$execute if score #keep mtg.match matches 0 run return run item replace entity @s $(slot) with air
$item modify entity @s $(slot) {function:"minecraft:set_count",count:{type:"minecraft:score",target:{type:"minecraft:fixed",name:"#keep"},score:"mtg.match"}}
