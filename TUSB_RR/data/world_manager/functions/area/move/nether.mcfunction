#> world_manager:area/move/nether
# ネザーに移動したときの演出


execute at @s run playsound minecraft:entity.blaze.shoot master @s ~ ~ ~ 4 0.5 0
title @s subtitle {"text":"= The Nether =","italic":true,"color":"dark_red"}
title @s title {"text":"ネザー","color":"red","bold":true,"underlined":true}

### Adv処理
tag @s remove Adv
