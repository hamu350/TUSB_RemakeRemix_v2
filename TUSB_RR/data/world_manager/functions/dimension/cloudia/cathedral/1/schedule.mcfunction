#> world_manager:dimension/cloudia/cathedral/1/schedule
#
# 
#
# @within function world_manager:dimension/cloudia/cathedral/

execute at @e[type=minecraft:armor_stand,tag=BossMarker.A] unless entity @e[distance=..8,tag=SpawnerMarker.A] run data modify storage remake_remix: boss.shinen_king.phase set value 2
execute if data storage remake_remix: boss.shinen_king{phase:1} run schedule function world_manager:dimension/cloudia/cathedral/1/schedule 1t

execute if data storage remake_remix: boss.shinen_king{phase:2} run tellraw @a {"translate": ""}
execute if data storage remake_remix: boss.shinen_king{phase:2} run schedule function world_manager:dimension/cloudia/cathedral/2/ 3s
