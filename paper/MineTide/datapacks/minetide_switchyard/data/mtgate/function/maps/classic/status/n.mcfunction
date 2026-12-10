execute unless dimension minecraft:overworld run return 0
execute if score #na mt.gate matches 0 if score #nb mt.gate matches 0 run tellraw @s {"translate":"minetide.text.b4a4d43951cb","fallback":"青队  外闸开 / 内闸闭  ·  怪潮走主路 → 下层转运道","color":"aqua","italic":false}
execute if score #na mt.gate matches 0 if score #nb mt.gate matches 1 run tellraw @s {"translate":"minetide.text.4d1f62c8f47f","fallback":"青队  外闸开 / 内闸闭  ·  怪潮走主路 → 上层栈道","color":"aqua","italic":false}
execute if score #na mt.gate matches 1 if score #nb mt.gate matches 0 run tellraw @s {"translate":"minetide.text.c5edb88e3cec","fallback":"青队  内闸开 / 外闸闭  ·  怪潮走侧矿道 → 下层转运道","color":"aqua","italic":false}
execute if score #na mt.gate matches 1 if score #nb mt.gate matches 1 run tellraw @s {"translate":"minetide.text.5946e1b5c9c4","fallback":"青队  内闸开 / 外闸闭  ·  怪潮走侧矿道 → 上层栈道","color":"aqua","italic":false}
