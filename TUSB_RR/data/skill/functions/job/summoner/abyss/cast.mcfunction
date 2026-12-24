#> skill:job/summoner/abyss/cast

# たらい
execute as @e[distance=..24,type=#lib:mob,tag=Enemy] at @s anchored eyes positioned ^ ^ ^ anchored feet positioned ~ ~1.0 ~ run function skill:job/summoner/abyss/summon

# 演出
execute as @e[distance=..24,type=#lib:mob,tag=Enemy] at @s run particle dragon_breath ~ ~1 ~ 1 0.7 1 0.1 80 force
execute as @e[distance=..24,type=#lib:mob,tag=Enemy] at @s run playsound block.respawn_anchor.deplete master @a[distance=..32] ~ ~ ~ 2 1 0.1

# 範囲攻撃
execute at @e[tag=Abyss] run function skill:job/summoner/abyss/schedule/attack

execute in minecraft:overworld run schedule function skill:job/summoner/abyss/schedule/ 1t
