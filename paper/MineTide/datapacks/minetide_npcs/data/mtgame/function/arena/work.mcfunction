execute if score #build mt.maps matches 1..6 run return run function mtengine:build_tick
execute if score #op mtg.match matches 1 unless score #departed mtg.match matches 1 run return 0
execute if score #op mtg.match matches 1 if score #countdown mtg.match matches 1.. run return 0
execute if score #op mtg.match matches 2 unless score #clean mt.edit matches 1 run return 0
execute if score #active mt.maps matches 1 in mtarena:classic run return run function mtgame:arena/ready
execute if score #active mt.maps matches 2 in mtarena:shaft run return run function mtgame:arena/ready
execute if score #active mt.maps matches 3 in mtarena:fungus run return run function mtgame:arena/ready
execute if score #active mt.maps matches 4 in mtarena:reactor run return run function mtgame:arena/ready
execute if score #active mt.maps matches 5 in mtarena:cryolab run return run function mtgame:arena/ready
execute if score #active mt.maps matches 6 in mtarena:collider run return run function mtgame:arena/ready
