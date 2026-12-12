#> world_manager:area/move/chaos_skyland
# 混沌世界に移動したときの演出

execute at @s run playsound minecraft:entity.evoker.prepare_attack master @s ~ ~ ~ 4 1 0
title @s subtitle {"text":"= Chaos Sky Land =","italic":true,"color":"dark_purple"}
title @s title {"text":"混沌世界","color": "dark_purple","bold":true,"underlined":true}

### Adv処理
tag @s remove Adv
