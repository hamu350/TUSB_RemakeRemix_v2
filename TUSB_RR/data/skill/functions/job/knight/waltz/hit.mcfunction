#> skill:job/knight/waltz/hit

# 演出
execute as @e[tag=Waltz] at @s run particle sweep_attack ~ ~ ~ 4 4 4 0.1 50 force
execute as @e[tag=Waltz] at @e[type=#lib:mob,distance=..60,tag=!waltz,limit=6] run function skill:job/knight/waltz/vfx

# damage
data modify storage score_damage: Argument set value {Damage:300.00,DamageType:"None"}
execute at @e[tag=Waltz] as @e[tag=Enemy,type=#lib:mob,distance=..60] run function score_damage:api/attack
data remove storage score_damage: Argument

# loop
execute if entity @e[tag=Waltz] run schedule function skill:job/knight/waltz/hit 1t
