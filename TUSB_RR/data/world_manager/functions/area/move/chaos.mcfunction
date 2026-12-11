#> world_manager:area/move/chaos
# 移動したときの演出

execute at @s run playsound minecraft:entity.evoker.prepare_attack master @s ~ ~ ~ 4 1 0
title @s subtitle {"text":"§1= Space Time : §k??? §1=","italic":true}
title @s title {"text":"時空間ノ狭間","color":"light_purple","bold":true,"underlined":true}

### Adv処理
tag @s add Adv
