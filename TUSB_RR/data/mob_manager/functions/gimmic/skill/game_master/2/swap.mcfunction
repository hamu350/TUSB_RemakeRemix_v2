#> mob_manager:gimmic/skill/game_master/2/swap
#
# 
#
# @within function mob_manager:gimmic/skill/game_master/2/

# HPの割合をMPに変換
    scoreboard players operation @s TUSB = @s HP
    scoreboard players operation @s TUSB *= $1000 Const
    execute store result score @s TUSB_sub run attribute @s minecraft:generic.max_health get 1
    scoreboard players operation @s TUSB /= @s TUSB_sub
    scoreboard players operation @s TUSB *= @s MPMax
    execute store result score @s GM.2_MP run scoreboard players operation @s TUSB /= $1000 Const
# HPの割合をMPに変換
    scoreboard players operation @s TUSB = @s MP
    scoreboard players operation @s TUSB *= $1000 Const
    scoreboard players operation @s TUSB_sub = @s MPMax
    scoreboard players operation @s TUSB /= @s TUSB_sub
    execute store result score @s TUSB_sub run attribute @s minecraft:generic.max_health get 1
    scoreboard players operation @s TUSB *= @s TUSB_sub
    execute store result score @s GM.2_HP run scoreboard players operation @s TUSB /= $10 Const
# 実行
    scoreboard players operation @s MP = @s GM.2_MP
    scoreboard players operation @s MP < @s MPMax
    scoreboard players operation @s ScoreToHealth = @s GM.2_HP
