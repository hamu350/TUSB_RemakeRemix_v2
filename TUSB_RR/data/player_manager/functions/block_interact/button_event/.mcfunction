#> player_manager:block_interact/button_event/

## inf_boss
execute if entity @s[advancements={player_manager:block_interact/button_event={inf_boss=true}}] run function mob_manager:boss/infinity_boss/makeup/1
execute if entity @s[advancements={player_manager:block_interact/button_event={inf_boss_2=true}}] run function player_manager:block_interact/sign_event/infinity_boss/admission

# 焼却炉
execute if entity @s[advancements={player_manager:block_interact/button_event={incinerator=true}}] positioned -2719 86 -365 run function player_manager:block_interact/button_event/incinerator

## スキル設定場の超作業台
execute unless entity @s[advancements={player_manager:block_interact/button_event={super_craft=false,super_craft2=false}}] run function player_manager:block_interact/button_event/super_craft/

## テーブルマウンテンの無限金床
execute in minecraft:overworld positioned 16 114 -2231 if block ~ ~ ~ minecraft:command_block{powered:true} positioned 16 116 -2230 run function player_manager:block_interact/button_event/reload_anvil/

## GameMaster
execute if entity @s[advancements={player_manager:block_interact/button_event={game_master=true}}] run function player_manager:block_interact/sign_event/game_master/admission

## ワープクリスタルの解除を確認
function world_manager:area/portal/open_warp_crystal

advancement revoke @s only player_manager:block_interact/button_event
