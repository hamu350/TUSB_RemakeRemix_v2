#> mob_manager:boss/game_master/makeup/
#
# 

# ボス部屋封鎖
data modify storage tusb_remake: game_master.battle set value 1b

# タグ付け
execute as @e[type=armor_stand,tag=Boss_Marker.C] at @s run tag @a[distance=..60,gamemode=!spectator] add GameMasterBattle

# ボスボタン除去
setblock -3014 101 0 air

# 帰還看板除去
setblock -3007 100 0 red_carpet

# 報酬量設定
scoreboard players reset _ game_master.reward

# CountDown:5
data modify storage remake_remix: boss.game_master.CountDown set value 5

# makeup
function mob_manager:boss/game_master/makeup/1
