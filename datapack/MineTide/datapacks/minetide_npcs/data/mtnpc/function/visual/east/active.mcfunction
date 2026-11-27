execute unless entity fceaa5f1-f26c-5728-ba83-7f12f1a3c838 run function mtnpc:visual/east/spawn_item
execute unless entity e11cfcdd-f5f3-57b7-b9ba-94599290e6ef run function mtnpc:visual/east/spawn_label
data modify entity fceaa5f1-f26c-5728-ba83-7f12f1a3c838 item set from storage mtnpc:anvils east.item
execute unless score #east_state mtn.sys matches 2 if entity 547579b2-b33d-5988-9d48-6491d8b53fe2 run kill 547579b2-b33d-5988-9d48-6491d8b53fe2
execute if score #east_state mtn.sys matches 1 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 11 run function mtnpc:visual/east/preview
execute if score #east_state mtn.sys matches 2 run function mtnpc:visual/east/working
execute if score #east_state mtn.sys matches 3 unless score e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys matches 12 run function mtnpc:visual/east/ready
