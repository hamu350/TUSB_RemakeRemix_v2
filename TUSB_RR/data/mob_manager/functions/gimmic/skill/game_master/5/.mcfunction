#> mob_manager:gimmic/skill/game_master/5
#
# 
#
# @within function mob_manager:gimmic/skill/game_master/

# me
    execute as @e[tag=GM,limit=1] run me §l§c爆発は芸術だ！
    execute as @e[tag=GM,limit=1] run me §l§e爆発は芸術だ！
    execute as @e[tag=GM,limit=1] run me §l§2爆発は芸術だ！
    execute as @e[tag=GM,limit=1] run me §l§3爆発は芸術だ！
    execute as @e[tag=GM,limit=1] run me §l§d爆発は芸術だ！
# title
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] times 10 30 10
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] title {"translate": "§l§4５５５"}
# 5つの爆弾を設置
    scoreboard players set _ blast 5
    function mob_manager:gimmic/skill/game_master/5/blast

# 1段目のみ敵を爆破
    execute at @e[tag=GM,limit=1] as @e[tag=Enemy,distance=..64,limit=8,team=!Boss] unless entity @e[tag=GM,limit=1] run function mob_manager:gimmic/skill/game_master/5/mob_blast
