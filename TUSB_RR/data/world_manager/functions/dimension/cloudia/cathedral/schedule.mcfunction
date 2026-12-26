#> world_manager:dimension/cloudia/cathedral/schedule
#
# 
#
# @within function world_manager:dimension/cloudia/cathedral/

execute if data storage remake_remix: boss.shinen_king{phase:1} as @e[type=minecraft:armor_stand,tag=BossMarker.A] at @s run schedule function world_manager:dimension/cloudia/cathedral/1/ 5s

execute if entity @e[type=minecraft:armor_stand,tag=BossMarker.A] run schedule function world_manager:dimension/cloudia/cathedral/schedule 1t
