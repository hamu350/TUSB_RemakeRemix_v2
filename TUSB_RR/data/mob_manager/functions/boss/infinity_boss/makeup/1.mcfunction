#> mob_manager:boss/infinity_boss/makeup/1
#
# 

# スコア加算
scoreboard players add Count MakeupTick.B 1

# loop
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches ..243 run function mob_manager:boss/infinity_boss/makeup/2.loop

# summon
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s positioned ~ ~2 ~ if score Count MakeupTick.B matches 244.. run function mob_manager:boss/infinity_boss/makeup/4.summon
