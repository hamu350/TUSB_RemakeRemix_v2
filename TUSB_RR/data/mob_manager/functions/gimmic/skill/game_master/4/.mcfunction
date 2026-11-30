#> mob_manager:gimmic/skill/game_master/4
#
# 
#
# @within function mob_manager:gimmic/skill/game_master/

# me
    execute as @e[tag=GM,limit=1] run me §lFour of a Kind
# title
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] times 10 30 10
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] title {"translate": "§l§4４４４"}
