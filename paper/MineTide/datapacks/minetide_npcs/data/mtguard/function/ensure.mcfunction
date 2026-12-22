execute unless score #active mt.maps matches 2 run return 0
execute if score #build mt.maps matches 1..6 run return 0
scoreboard players set #pulse mtguard.work 0
execute in mtarena:shaft positioned 50.5 79 60.5 if loaded ~ ~ ~ run function mtguard:nw/ensure
execute in mtarena:shaft positioned 75.5 78 56.5 if loaded ~ ~ ~ run function mtguard:ne/ensure
execute in mtarena:shaft positioned 56.5 78 71.5 if loaded ~ ~ ~ run function mtguard:sw/ensure
execute in mtarena:shaft positioned 73.5 78 71.5 if loaded ~ ~ ~ run function mtguard:se/ensure
