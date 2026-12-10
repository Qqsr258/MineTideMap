scoreboard objectives add mtg.side dummy
scoreboard objectives add mtg.side_hp dummy
scoreboard objectives add mtg.side_max dummy
scoreboard objectives add mtg.side_green dummy
scoreboard objectives add mtg.sb_north dummy {"translate":"minetide.shaft.variant.text.9a59b1eabf8c","fallback":"青队 · 队伍状态","color":"aqua","bold":true}
scoreboard objectives add mtg.sb_east dummy {"translate":"minetide.text.e6cf6754a0b4","fallback":"橙队 · 队伍状态","color":"gold","bold":true}
function mtgame:sidebar/hide
scoreboard objectives modify mtg.sb_north displayname {"translate":"minetide.shaft.variant.text.9a59b1eabf8c","fallback":"青队 · 队伍状态","color":"aqua","bold":true}
scoreboard objectives modify mtg.sb_east displayname {"translate":"minetide.text.e6cf6754a0b4","fallback":"橙队 · 队伍状态","color":"gold","bold":true}
