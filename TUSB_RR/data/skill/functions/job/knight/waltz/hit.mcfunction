#> skill:job/knight/waltz/hit

execute as @e[tag=waltz] at @s run particle sweep_attack ~ ~ ~ 4 4 4 0.1 80 force
execute as @e[tag=waltz] at @s run function skill:job/knight/waltz/otomitame
data modify storage score_damage: Argument set value {Damage:25.00,DamageType:"None"}
execute at @e[tag=waltz] as @e[tag=Enemy,type=#lib:mob,distance=..60] run function score_damage:api/attack
data remove storage score_damage: Argument
execute if entity @e[tag=waltz] run schedule function skill:job/knight/waltz/hit 1t
