#> mob_manager:boss/infinity_boss/makeup/
#
#> 羊を倒すとここが実行される感じ
#>
#>
#> 実行順：sound1+message1⇒message2+CountDown⇒particle1+sound2⇒summon
scoreboard players add Count MakeupTick.B 1

# ボス部屋封鎖
data modify storage tusb_remake: infinity_boss.battle set value 1b

# タグ付け
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s run tag @a[distance=..20] add InfinityBossBattle

# ボスボタン除去
setblock -2986 221 -41 air

# 帰還看板除去
setblock -2981 220 -41 air

# 報酬量設定
scoreboard players reset _ infinity_boss.reward

# これasは全dim探索するけどatはどうなのかわからないから検証する必要あり

# schedule loopしてるからexecute as atが消えてて指定した座標で実行できていない

#> 最初の演出
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches 2 run function mob_manager:boss/infinity_boss/makeup/sound1
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches 2 run function mob_manager:boss/infinity_boss/makeup/message1

#> メッセージ2
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches 82 run function mob_manager:boss/infinity_boss/makeup/message2

#> 5
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches 102 run function mob_manager:boss/infinity_boss/makeup/countdown

#> 4
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches 122 run function mob_manager:boss/infinity_boss/makeup/countdown

#> 3
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches 142 run function mob_manager:boss/infinity_boss/makeup/countdown

#> 2
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches 162 run function mob_manager:boss/infinity_boss/makeup/countdown

#> 1
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches 182 run function mob_manager:boss/infinity_boss/makeup/countdown

#> 魔法陣出現
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches 202 run function mob_manager:boss/infinity_boss/makeup/sound2
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s positioned ~ ~2 ~ if score Count MakeupTick.B matches 202..242 run function mob_manager:boss/infinity_boss/makeup/particle1

#> summon
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s positioned ~ ~2 ~ if score Count MakeupTick.B matches 243.. run function mob_manager:boss/infinity_boss/makeup/summon
execute as @e[type=armor_stand,tag=Boss_Marker.B] at @s if score Count MakeupTick.B matches ..243 run schedule function mob_manager:boss/infinity_boss/makeup/ 1t
