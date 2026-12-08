#> world_manager:personal_locker/open/seek
# 


execute if block ~ ~ ~ minecraft:ender_chest run function world_manager:personal_locker/open/personal
execute unless block ~ ~ ~ minecraft:ender_chest positioned ^ ^ ^0.1 run function world_manager:personal_locker/open/seek
