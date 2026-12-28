#> world_manager:dimension/cloudia/boss/end/4

# ブロック設置
execute as @e[type=minecraft:armor_stand,tag=BossMarker.A,limit=1] at @s run fill ~1 ~3 ~1 ~-1 ~3 ~-1 netherite_block replace

schedule function world_manager:dimension/cloudia/boss/end/5 10t
