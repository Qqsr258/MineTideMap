execute if score #choice mt.field matches -2 if score #sx mt.field = #gx mt.field if score #sz mt.field = #gz mt.field run return run function mttide:field/final_approach
execute if score #choice mt.field matches 0.. if score #sx mt.field = #tx mt.field if score #sz mt.field = #tz mt.field run return run function mttide:field/cross
return run function mttide:field/within
