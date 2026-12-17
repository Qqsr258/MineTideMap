$execute if score #active mt.maps matches 2 run return run function mttide:maps/shaft/field/validate_position {floor:"$(floor)",x:"$(x)",z:"$(z)"}
$execute if score #active mt.maps matches 3 run return run function mttide:maps/reactor/field/validate_position {floor:"$(floor)",x:"$(x)",z:"$(z)"}
$execute if score #active mt.maps matches 4 run return run function mttide:maps/cryolab/field/validate_position {floor:"$(floor)",x:"$(x)",z:"$(z)"}
$execute if score #active mt.maps matches 5 run return run function mttide:maps/collider/field/validate_position {floor:"$(floor)",x:"$(x)",z:"$(z)"}
$return run function mttide:maps/classic/field/validate_position {floor:"$(floor)",x:"$(x)",z:"$(z)"}
