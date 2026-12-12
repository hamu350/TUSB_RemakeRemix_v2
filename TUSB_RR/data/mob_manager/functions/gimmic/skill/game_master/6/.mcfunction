#> mob_manager:gimmic/skill/game_master/6
#
# 
#
# @within function mob_manager:gimmic/skill/game_master/

# title
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] times 10 30 10
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] subtitle ["",{"text":"k","bold":true,"obfuscated":true,"color":"black"},{"text":"§l§d顕現：堕落ノ邪神","bold":true,"color":"dark_red"},{"text":"k","bold":true,"obfuscated":true,"color":"black"}]
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] title {"translate": "§l§4６６６"}
    execute at @e[tag=GM,limit=1] run function mob_manager:gimmic/skill/game_master/6/summon
