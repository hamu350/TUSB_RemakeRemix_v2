#> skill:job/summoner/tesla_flare/cast

# 演出
execute at @s run playsound minecraft:entity.enderman.teleport master @a[distance=..24] ~ ~ ~ 2 0.7 0
execute at @s run particle portal ~ ~1 ~ 0 0.5 0 1 200 force @a[distance=..24]

# 発動
execute if score @s ActivatedSkill matches 6310..6319 as @e[distance=..24,type=#lib:mob,tag=Enemy] run function skill:job/summoner/tesla_flare/tp
