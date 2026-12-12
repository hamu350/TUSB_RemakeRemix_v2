#> mob_manager:boss/game_master/schedule

execute positioned -3019 95 -24 as @a[dx=38,dy=1,dz=48] unless data entity @s {Health:0f} run function mob_manager:boss/game_master/shoot_player
execute positioned -3019 95 -24 as @e[dx=38,dy=1,dz=48,team=!Boss,tag=Enemy] run function mob_manager:boss/game_master/shoot_mob
execute as @a if score @s UNO matches 1 run function mob_manager:gimmic/skill/game_master/1/uno
execute store success storage tusb_remake: game_master.live byte 1 if entity @e[limit=1,sort=nearest,type=skeleton,tag=GM]
schedule function mob_manager:boss/game_master/schedule 1t
execute unless data storage tusb_remake: game_master{live:1b} run schedule clear mob_manager:boss/game_master/schedule

# 緩衝体力なくなったらENDモード
execute store result score _ GMA run data get entity @e[type=skeleton,tag=GM,limit=1] AbsorptionAmount
execute as @e[type=skeleton,tag=GM] at @s unless score _ GMA matches 1.. unless entity @e[tag=GMend] run function mob_manager:boss/game_master/end

# ボスバー！
execute as @e[type=skeleton,tag=GM] at @s run bossbar set minecraft:game_master players @a[distance=..60]
execute store result bossbar minecraft:game_master value run data get entity @e[limit=1,sort=nearest,type=skeleton,tag=GM] AbsorptionAmount 1

execute as @e[type=skeleton,tag=GM] at @s unless entity @a[distance=..60,tag=GameMasterBattle,scores={HP=1..}] run function mob_manager:boss/game_master/bosswin/
