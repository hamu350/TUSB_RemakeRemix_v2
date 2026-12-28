#> world_manager:dimension/cloudia/boss/2/schedule
#
# 
#
# @within function world_manager:dimension/cloudia/boss/2/

execute at @e[type=minecraft:armor_stand,tag=BossMarker.A] unless entity @e[distance=..8,tag=SpawnerMarker.A] run data modify storage remake_remix: boss.shinen_king.phase set value 3

execute if data storage remake_remix: boss.shinen_king{phase:2} run schedule function world_manager:dimension/cloudia/boss/2/schedule 1t

execute if data storage remake_remix: boss.shinen_king{phase:3} as @e[type=minecraft:armor_stand,tag=BossMarker.A,limit=1] at @s run function world_manager:dimension/cloudia/boss/3/
