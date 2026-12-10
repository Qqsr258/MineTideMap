data modify storage mtmaps:wall slots set value {}
$data modify storage mtmaps:wall slots.slot0 set from storage mtmaps:wall catalog[$(i0)]
execute if data storage mtmaps:wall slots.slot0 run execute unless entity 6765d1ff-f97a-546c-ac10-cf7cfe0748fb run summon minecraft:interaction 51.815 141.125 15.910 {UUID:[I;1734726143,-109423508,-1408184452,-33076997],Tags:["mtwall.v5","mtwall.use_slot0"],Invulnerable:1b,width:2.03f,height:0.392f,response:1b}
execute unless data storage mtmaps:wall slots.slot0 if entity 6765d1ff-f97a-546c-ac10-cf7cfe0748fb run kill 6765d1ff-f97a-546c-ac10-cf7cfe0748fb
$data modify storage mtmaps:wall slots.slot1 set from storage mtmaps:wall catalog[$(i1)]
execute if data storage mtmaps:wall slots.slot1 run execute unless entity c0b1578b-e525-53c7-8c71-c0f13a2106e6 run summon minecraft:interaction 51.815 141.125 18.090 {UUID:[I;-1062119541,-450538553,-1938702095,975242982],Tags:["mtwall.v5","mtwall.use_slot1"],Invulnerable:1b,width:2.03f,height:0.392f,response:1b}
execute unless data storage mtmaps:wall slots.slot1 if entity c0b1578b-e525-53c7-8c71-c0f13a2106e6 run kill c0b1578b-e525-53c7-8c71-c0f13a2106e6
$data modify storage mtmaps:wall slots.slot2 set from storage mtmaps:wall catalog[$(i2)]
execute if data storage mtmaps:wall slots.slot2 run execute unless entity 957cc3e9-c27b-5e3d-82a9-b1a9c83276ec run summon minecraft:interaction 51.815 140.675 15.910 {UUID:[I;-1786985495,-1032102339,-2102808151,-936216852],Tags:["mtwall.v5","mtwall.use_slot2"],Invulnerable:1b,width:2.03f,height:0.392f,response:1b}
execute unless data storage mtmaps:wall slots.slot2 if entity 957cc3e9-c27b-5e3d-82a9-b1a9c83276ec run kill 957cc3e9-c27b-5e3d-82a9-b1a9c83276ec
$data modify storage mtmaps:wall slots.slot3 set from storage mtmaps:wall catalog[$(i3)]
execute if data storage mtmaps:wall slots.slot3 run execute unless entity 9e06fcdc-5159-5f32-b4cd-1c186ccc3089 run summon minecraft:interaction 51.815 140.675 18.090 {UUID:[I;-1643709220,1364811570,-1261626344,1825321097],Tags:["mtwall.v5","mtwall.use_slot3"],Invulnerable:1b,width:2.03f,height:0.392f,response:1b}
execute unless data storage mtmaps:wall slots.slot3 if entity 9e06fcdc-5159-5f32-b4cd-1c186ccc3089 run kill 9e06fcdc-5159-5f32-b4cd-1c186ccc3089
execute if score #wallpage mt.maps matches 1.. run execute unless entity 38e9c75b-1ee2-54e9-84bb-bb1a4df46981 run summon minecraft:interaction 51.125 141.605 15.120 {UUID:[I;954845019,518149353,-2068071654,1307863425],Tags:["mtwall.v5","mtwall.use_prev"],Invulnerable:1b,width:0.65f,height:0.37f,response:1b}
execute unless score #wallpage mt.maps matches 1.. if entity 38e9c75b-1ee2-54e9-84bb-bb1a4df46981 run kill 38e9c75b-1ee2-54e9-84bb-bb1a4df46981
execute if score #wallpage mt.maps matches 1.. run data modify entity ea4a7f99-3729-5ae8-88bd-c6e92cbaef0f text set value "{\"text\":\"◀\",\"color\":\"yellow\",\"bold\":true}"
execute unless score #wallpage mt.maps matches 1.. run data modify entity ea4a7f99-3729-5ae8-88bd-c6e92cbaef0f text set value "{\"text\":\"◀\",\"color\":\"dark_gray\",\"bold\":true}"
execute if score #wallpage mt.maps < #lastpage mt.maps run execute unless entity 917479fe-9778-5e7f-8a0f-894962d34990 run summon minecraft:interaction 51.125 141.605 18.880 {UUID:[I;-1854637570,-1753719169,-1978693303,1658014096],Tags:["mtwall.v5","mtwall.use_next"],Invulnerable:1b,width:0.65f,height:0.37f,response:1b}
execute unless score #wallpage mt.maps < #lastpage mt.maps if entity 917479fe-9778-5e7f-8a0f-894962d34990 run kill 917479fe-9778-5e7f-8a0f-894962d34990
execute if score #wallpage mt.maps < #lastpage mt.maps run data modify entity a26f5bbe-6d2e-5240-89d0-85e2e56a48f6 text set value "{\"text\":\"▶\",\"color\":\"yellow\",\"bold\":true}"
execute unless score #wallpage mt.maps < #lastpage mt.maps run data modify entity a26f5bbe-6d2e-5240-89d0-85e2e56a48f6 text set value "{\"text\":\"▶\",\"color\":\"dark_gray\",\"bold\":true}"
