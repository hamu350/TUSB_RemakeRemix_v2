#> mob_manager:boss/game_master/bossdefeat/
# ボスが敗北した時実行

execute at @e[limit=1,tag=GMend] run playsound minecraft:entity.ender_dragon.death hostile @a[distance=..60] ~ ~ ~ 0.5 1 0.5

execute as @e[limit=1,tag=GMend] at @s run me こんなものが出てくるなんて...チートとしか思えないな...

# 勝利宣言
tellraw @a {"text":"*§0kk§r§4GameMaster§0§kk§rは討伐された！"}

schedule clear mob_manager:boss/game_master/bosswin/end

forceload add -2950 -71 -3000 -11

schedule function mob_manager:boss/game_master/reset 2t

# 報酬配置
function mob_manager:boss/game_master/bossdefeat/reward

# 討伐回数を加算
scoreboard players add GameMasterDefeated _ 1
