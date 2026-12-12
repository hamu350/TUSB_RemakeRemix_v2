#> mob_manager:boss/game_master/makeup/
#
# 

# ボス部屋封鎖
data modify storage tusb_remake: game_master.battle set value 1b

# タグ付け
execute as @e[type=armor_stand,tag=Boss_Marker.C] at @s run tag @a[distance=..60,gamemode=!spectator] add GameMasterBattle

# ボスボタン除去
setblock -2990 71 -41 air

# 帰還看板除去
setblock -2983 70 -41 red_carpet

# 報酬量設定
scoreboard players reset _ game_master.reward
