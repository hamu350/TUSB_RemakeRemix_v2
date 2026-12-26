#> player_manager:death/hardcore
#
# ハードコア時の処理
#
# @within function player_manager:death/

execute if data storage tusb_remake: settings{hardcore:true} run tag @s add death
execute if data storage tusb_remake: settings{hardcore:true} run gamemode spectator @s
