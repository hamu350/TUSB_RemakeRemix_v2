#> world_manager:area/move/cloudia
# クラウディアに移動したときの演出

execute at @s[x=-2725,y=88,z=-382,distance=3..] run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 4 0.5 0
title @s[x=-2725,y=88,z=-382,distance=3..] subtitle {"text":"= Cloudia =","italic":true,"color":"gray"}
title @s[x=-2725,y=88,z=-382,distance=3..] title {"text":"クラウディア","color":"white","bold":true,"underlined":true}

execute positioned -1892 96 -134 if entity @s[distance=..2] run title @s subtitle {"text":"= 河豚料理店「不遇」 =","italic":true,"color":"blue"}
execute positioned -1892 96 -134 if entity @s[distance=..2] run title @s title {"text":" 制作者の隠れ家 ","color":"yellow","bold":true,"underlined":true}

### エリア侵入記録
data modify storage tusb_remake: area_name.cloudia set value "クラウディア"

### Adv処理
tag @s add Adv

# 向きを修正
execute at @s[x=-2482,y=6,z=-137,distance=..5] run tp @s ~ ~ ~ 270 0

# 向きを修正
execute at @s[x=-1783,y=113,z=-137,distance=..5] run tp @s ~ ~ ~ 270 0
