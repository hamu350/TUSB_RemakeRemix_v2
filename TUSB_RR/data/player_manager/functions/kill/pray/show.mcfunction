#> player_manager:kill/pray/show
# 祈りを捧げるを表示する

## 祈り(最後の手段)
scoreboard players enable @s kill
tellraw @s [{"text":"[最終手段] ","bold":true,"color":"gray"},{"text":"命を散らす","color":"dark_aqua","bold":true,"underlined":true,"clickEvent":{"action":"run_command","value":"/trigger kill set 1"},"hoverEvent":{"action":"show_text","value":{"text":"/kill @s","color":"red"}}}]
tag @s remove Pray
