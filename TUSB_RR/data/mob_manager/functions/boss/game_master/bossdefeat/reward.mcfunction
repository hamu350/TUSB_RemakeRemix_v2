#> mob_manager:boss/game_master/bossdefeat/reward
# GameMaster.Rewardの数だけ報酬を配置

loot insert -2721 19 105 loot asset:item/instant/egg/game_master_reward
scoreboard players remove _ GameMaster.Reward 1
execute if score _ GameMaster.Reward matches 1.. run schedule function mob_manager:boss/game_master/bossdefeat/reward 1t
