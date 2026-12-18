execute if score #active mt.maps matches 4 run return run function mttide:maps/reactor/move/resume_target
execute if score #active mt.maps matches 5 run return run function mttide:maps/cryolab/move/resume_target
execute if score #active mt.maps matches 6 run return run function mttide:maps/collider/move/resume_target
execute if score #active mt.maps matches 2 run return run function mttide:maps/shaft/move/resume_target
return run function mttide:maps/classic/move/resume_target
