#> world_manager:dimension/cloudia/boss/4/schedule
#
# 
#
# @within function world_manager:dimension/cloudia/boss/4/

execute at @e[type=minecraft:armor_stand,tag=BossMarker.A] unless entity @e[distance=..8,tag=SpawnerMarker.A] unless entity @e[type=minecraft:zombie,tag=Cloudia.Boss] run data modify storage remake_remix: boss.shinen_king.phase set value 5

execute if data storage remake_remix: boss.shinen_king{phase:4} run schedule function world_manager:dimension/cloudia/boss/4/schedule 1t

execute if data storage remake_remix: boss.shinen_king{phase:5} run schedule function world_manager:dimension/cloudia/boss/end/1 2s
