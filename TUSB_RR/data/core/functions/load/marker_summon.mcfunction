#> core:load/marker_summon
#
# 
#
# @within function core:load/once

execute positioned -2976 219 -41 run kill @e[tag=Boss_Marker.B,distance=..3]
execute positioned -2986 69 -41 run kill @e[tag=Boss_Marker.C,distance=..3]

execute in overworld unless entity @e[tag=Boss_Marker.B] run summon minecraft:armor_stand -2976 219 -41 {NoGravity:1b,Invulnerable:1b,Invisible:1b,Tags:["Boss_Marker.B","CantUseEnderChestAreaLarge","CantTp"]}
execute in overworld unless entity @e[tag=Boss_Marker.C] run summon minecraft:armor_stand -2986 69 -41 {NoGravity:1b,Invulnerable:1b,Invisible:1b,Tags:["Boss_Marker.C","CantUseEnderChestAreaLarge","CantTp"]}

execute in overworld run forceload remove -2976 -41 -2976 -41
execute in overworld run forceload remove -2986 -41 -2986 -41
