$execute unless score #starget mt.ai matches $(pid) run return 0
execute unless function mttide:field/open_floor run return 0
execute if data storage mttide:work runner.chase.near run return run function mttide:field/arrived
return run function mttide:physics/straight with storage mttide:work runner.chase
