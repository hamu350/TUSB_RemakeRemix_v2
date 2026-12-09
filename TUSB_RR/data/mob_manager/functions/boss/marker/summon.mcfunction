#> mob_manager:boss/marker/summon
#
# 
#
# @within function core:load/once

execute positioned -3001 198 0 run kill @e[tag=Boss_Marker.B]
execute positioned -3001 99 0 run kill @e[tag=Boss_Marker.C]

execute in overworld unless entity @e[tag=Boss_Marker.B] run summon minecraft:armor_stand -3001 198 0 {NoGravity:1b,Invulnerable:1b,Invisible:1b,Tags:["Boss_Marker.B","CantUseEnderChestAreaLarge","CantTp"]}
execute in overworld unless entity @e[tag=Boss_Marker.C] run summon minecraft:armor_stand -3001 99 0 {NoGravity:1b,Invulnerable:1b,Invisible:1b,Tags:["Boss_Marker.C","CantUseEnderChestAreaLarge","CantTp"]}

execute in overworld run forceload remove -3001 0 -3001 0
