#> mob_manager:boss/game_master/bosswin/end
#
# 
#
execute if score _ GM.CountDown matches 1.. run scoreboard players remove _ GM.CountDown 1

title @a times 0 1.1 0
title @a actionbar {"translate": "§4後 %1$s秒","with": [{ "score": {"name": "_","objective":"GM.CountDown"}}]}

schedule function mob_manager:boss/game_master/bosswin/end 1s
execute if score _ GM.CountDown matches 0 run schedule clear mob_manager:boss/game_master/bosswin/end
execute if score _ GM.CountDown matches 0 run function mob_manager:boss/game_master/bosswin/kill
