#> world_manager:area/move/
# エリア移動した時の処理


# ディメンションの番号を設定
    scoreboard players operation @s USBDimension = @s AreaChangeFlag

# エリア処理持ち込み判定 BringItemError
    execute at @s run function world_manager:area/move/check_item/

### テーブルマウンテンに移動できたとき
tag @s[scores={AreaChangeFlag=11}] add IgnoreEnderChest

### エリアタイトル表示
title @s[scores={AreaChangeFlag=-100..}] times 30 40 40
execute if entity @s[scores={AreaChangeFlag=0}] run function world_manager:area/move/skyland
execute if entity @s[scores={AreaChangeFlag=1}] run function world_manager:area/move/underworld
execute if entity @s[scores={AreaChangeFlag=10}] run function world_manager:area/move/cloudia
execute if entity @s[scores={AreaChangeFlag=11}] run function world_manager:area/move/table_mountain
execute if entity @s[scores={AreaChangeFlag=12}] run function world_manager:area/move/gullivers_land
execute if entity @s[scores={AreaChangeFlag=13}] run function world_manager:area/move/tocult_colde
execute if entity @s[scores={AreaChangeFlag=-100}] run function world_manager:area/move/nether
execute if entity @s[scores={AreaChangeFlag=-90}] run function world_manager:area/move/nether_trial
execute if entity @s[scores={AreaChangeFlag=-89}] run function world_manager:area/move/nether_dungeon
execute if entity @s[scores={AreaChangeFlag=110}] run function world_manager:area/move/end
execute if entity @s[scores={AreaChangeFlag=20}] run function world_manager:area/move/chaos

### エリア移動時に初期地点があった場合、そこに移動させる
### TODO: あとで座標ベタ打ちに変えた方がいいよ
execute if entity @s[scores={AreaChangeFlag=-100..}] run tp @s @e[distance=..4,tag=ViewPoint,limit=1]

### エリア移動時　スキル設定無効化
scoreboard players reset @s InstantChangeA
scoreboard players reset @s InstantChangeB
scoreboard players reset @s ModeChangeA
scoreboard players reset @s ModeChangeB

### お試しセットを渡すとこ
execute if entity @s[x=-2725,y=88,z=-382,distance=..2,scores={AreaChangeFlag=10},tag=TrialSet] run function world_manager:area/move/give_trialset

scoreboard players set @s AreaChangeFlag -999

# 一部アイテム消去
clear @s #all{NotTakeout:1b}
