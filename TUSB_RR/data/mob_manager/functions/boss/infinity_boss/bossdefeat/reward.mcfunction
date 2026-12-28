#> mob_manager:boss/infinity_boss/bossdefeat/reward
# InfinityBoss.Rewardの数だけ報酬を配置

loot insert -2721 19 105 loot asset:item/instant/egg/infinity_boss_reward
scoreboard players remove _ InfinityBoss.Reward 1
execute if score _ InfinityBoss.Reward matches 1.. run schedule function mob_manager:boss/infinity_boss/bossdefeat/reward 1t
