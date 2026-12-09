#> world_manager:area/move/chaos
# 混沌ノ領域に移動したときの演出

playsound minecraft:entity.evoker.prepare_attack master @a ~ ~ ~ 0.5 1 0.0
title @s subtitle {"text":"= Realm of Chaos =","italic":true,"color":"dark_blue"}
title @s title {"text":"混沌ノ領域","color":"dark_purple","bold":true,"underlined":true}

### Adv処理
tag @s add Adv
