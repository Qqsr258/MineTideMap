execute if block 38 80 121 #minecraft:wall_signs run data modify block 38 80 121 front_text.messages set value ["{\"translate\":\"minetide.text.5d148f5c093a\",\"fallback\":\"青队矿棚\"}","{\"translate\":\"minetide.text.0898e7598c2a\",\"fallback\":\"3 × 3 交矿区\"}","{\"translate\":\"minetide.text.ea5d7f685200\",\"fallback\":\"踩上自动存矿\"}","{\"translate\":\"minetide.text.90e27ff197b0\",\"fallback\":\"出棚沿铁轨北行\"}"]
execute if block 48 80 121 #minecraft:wall_signs run data modify block 48 80 121 front_text.messages set value ["{\"translate\":\"minetide.ui.board\",\"fallback\":\"Match Board\"}","{\"translate\":\"minetide.ui.routes\",\"fallback\":\"Two Routes\"}","{\"translate\":\"minetide.ui.stock\",\"fallback\":\"Stock & Goal\"}","{\"translate\":\"minetide.ui.waves\",\"fallback\":\"Live Wave Map\"}"]
setblock 51 78 118 minecraft:spruce_slab[type=top] keep
setblock 51 78 119 minecraft:spruce_slab[type=top] keep
data modify storage mtnpc:shaft furnishings.north set value 1b
