execute if data storage mtgame:death item{Slot:-106b} run return run function mtgame:death/resize {slot:"weapon.offhand"}
execute if data storage mtgame:death item{Slot:100b} run return run function mtgame:death/resize {slot:"armor.feet"}
execute if data storage mtgame:death item{Slot:101b} run return run function mtgame:death/resize {slot:"armor.legs"}
execute if data storage mtgame:death item{Slot:102b} run return run function mtgame:death/resize {slot:"armor.chest"}
execute if data storage mtgame:death item{Slot:103b} run return run function mtgame:death/resize {slot:"armor.head"}
$function mtgame:death/resize {slot:"container.$(Slot)"}
