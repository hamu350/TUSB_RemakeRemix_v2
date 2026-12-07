#> mob_manager:boss/game_master/makeup/
#
# 

# スコア加算
scoreboard players add Count MakeupTick.C 1

# summon
execute as @e[type=armor_stand,tag=Boss_Marker.C] at @s positioned ~ ~1 ~ if score Count MakeupTick.C matches 244.. run function mob_manager:boss/game_master/makeup/4.summon

# loop
execute as @e[type=armor_stand,tag=Boss_Marker.C] at @s if score Count MakeupTick.C matches ..243 run schedule function mob_manager:boss/game_master/makeup/1 1t
