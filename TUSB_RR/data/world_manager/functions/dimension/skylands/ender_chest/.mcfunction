#> world_manager:dimension/skylands/ender_chest/

scoreboard players add EnderChestEvent MobCastTime 1
execute if score EnderChestEvent MobCastTime matches 44.. run tellraw @a[distance=..64] {"text":"* エンダーチェストが嫌な予感を引き起こす！","color": "red","bold": true}
execute if score EnderChestEvent MobCastTime matches 44.. run playsound minecraft:block.portal.travel master @s 67.0 95.0 -94.0 0.15
execute if score EnderChestEvent MobCastTime matches 44.. run scoreboard players reset EnderChestEvent MobCastTime
execute if score EnderChestEvent MobCastTime matches 44.. run schedule function world_manager:event/rank/ 8s
kill @s
