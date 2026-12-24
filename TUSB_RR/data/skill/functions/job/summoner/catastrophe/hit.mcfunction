#> skill:job/summoner/catastrophe/hit

# 演出
execute as @e[tag=Catastrophe] at @s run particle portal ~ ~ ~ 4 4 4 0.1 80 force
execute as @e[tag=Catastrophe] at @s run function skill:job/summoner/catastrophe/vfx

# ダメージ
data modify storage score_damage: Argument set value {Damage:120.00,DamageType:"None"}
execute at @e[tag=Catastrophe] as @e[tag=Enemy,type=#lib:mob,distance=..15] run function score_damage:api/attack
data remove storage score_damage: Argument

# loop
execute if entity @e[tag=Catastrophe] run schedule function skill:job/summoner/catastrophe/hit 10t
