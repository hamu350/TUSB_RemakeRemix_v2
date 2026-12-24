#> skill:job/summoner/katatoro/hit

execute as @e[tag=FinalPoint] at @s run particle portal ~ ~ ~ 4 4 4 0.1 80 force
execute as @e[tag=FinalPoint] at @s run function skill:job/summoner/katatoro/vfx
data modify storage score_damage: Argument set value {Damage:120.00,DamageType:"None"}
execute at @e[tag=FinalPoint] as @e[tag=Enemy,type=#lib:mob,distance=..15] run function score_damage:api/attack
data remove storage score_damage: Argument
execute if entity @e[tag=FinalPoint] run schedule function skill:job/summoner/katatoro/hit 10t
