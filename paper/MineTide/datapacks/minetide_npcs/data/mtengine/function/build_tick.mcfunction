execute if score #ready mt.edit matches -1 run return run function mtengine:failed
execute unless score #ready mt.edit matches 1 run return 0
execute if score #build mt.maps matches 1 in mtarena:classic run return run function mtengine:commit
execute if score #build mt.maps matches 2 in mtarena:shaft run return run function mtengine:commit
execute if score #build mt.maps matches 3 in mtarena:fungus run return run function mtengine:commit
execute if score #build mt.maps matches 4 in mtarena:reactor run return run function mtengine:commit
execute if score #build mt.maps matches 5 in mtarena:cryolab run return run function mtengine:commit
execute if score #build mt.maps matches 6 in mtarena:collider run return run function mtengine:commit
