execute if data storage mtach:delivery slot{Slot:-106b} run return run function mtach:delivery/write {slot:"weapon.offhand"}
execute if data storage mtach:delivery slot{Slot:100b} run return run function mtach:delivery/write {slot:"armor.feet"}
execute if data storage mtach:delivery slot{Slot:101b} run return run function mtach:delivery/write {slot:"armor.legs"}
execute if data storage mtach:delivery slot{Slot:102b} run return run function mtach:delivery/write {slot:"armor.chest"}
execute if data storage mtach:delivery slot{Slot:103b} run return run function mtach:delivery/write {slot:"armor.head"}
$function mtach:delivery/write {slot:"container.$(Slot)"}
