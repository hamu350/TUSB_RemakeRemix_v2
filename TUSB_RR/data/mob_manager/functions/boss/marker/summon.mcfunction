#> mob_manager:boss/marker/summon
#
# 
#
# @within function core:load/once

execute positioned -3000 198 0 run kill @e[tag=BossMarker.B]
execute positioned -3000 99 0 run kill @e[tag=BossMarker.C]

execute in overworld unless entity @e[tag=BossMarker.B] run summon minecraft:armor_stand -3000 198 0 {NoGravity:1b,Invulnerable:1b,Invisible:1b,Tags:["BossMarker.B","CantUseEnderChestAreaLarge","CantTp"]}
execute in overworld unless entity @e[tag=BossMarker.C] run summon minecraft:armor_stand -3000 99 0 {NoGravity:1b,Invulnerable:1b,Invisible:1b,Tags:["BossMarker.C","CantUseEnderChestAreaLarge","CantTp"]}

execute in overworld run forceload remove -3000 0 -3000 0
