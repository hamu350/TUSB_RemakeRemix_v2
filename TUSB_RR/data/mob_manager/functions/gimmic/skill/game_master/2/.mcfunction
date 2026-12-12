#> mob_manager:gimmic/skill/game_master/2
#
# 
#
# @within function mob_manager:gimmic/skill/game_master/

# me
    execute as @e[tag=GM,limit=1] run me §l§dMP⇔HP
# title
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] times 10 30 10
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] subtitle {"translate": "§l§4"}
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] title {"translate": "§l§4２２２"}
# HP/MP入れ替え
    execute at @e[tag=GM,limit=1] as @a[distance=..64] at @s run function mob_manager:gimmic/skill/game_master/2/swap
