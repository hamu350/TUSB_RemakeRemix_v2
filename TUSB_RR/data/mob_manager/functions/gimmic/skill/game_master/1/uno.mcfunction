#> mob_manager:gimmic/skill/game_master/1/uno
#
# 
#
# @within function player_manager:show_text/trigger

# クリック時の処理 
    # me
        me §lUNO！
    # tag remove
        tag @s remove UNO
        scoreboard players reset @s UNO

execute as @e[tag=GM,limit=1] at @s run function mob_manager:gimmic/skill/game_master/stan
