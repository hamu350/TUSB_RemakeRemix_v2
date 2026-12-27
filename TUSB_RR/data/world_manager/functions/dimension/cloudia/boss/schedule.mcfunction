#> world_manager:dimension/cloudia/boss/schedule
#
# 
#
# @within function world_manager:dimension/cloudia/boss/

execute if data storage remake_remix: boss.shinen_king{phase:1} as @e[type=minecraft:armor_stand,tag=BossMarker.A] at @s run schedule function world_manager:dimension/cloudia/boss/1/ 5s

execute if entity @e[type=minecraft:armor_stand,tag=BossMarker.A] run schedule function world_manager:dimension/cloudia/boss/schedule 1t
