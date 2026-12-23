#> skill:job/ninja/choyaku/jump
#

playsound entity.experience_orb.pickup master @a[distance=..16] ~ ~ ~ 0.35 0.75 0
particle witch ~ ~ ~ 0.05 0.2 0.05 0 100

execute if score @s seiyou matches 1..19 run data modify storage score_damage: Argument set value {Damage:50.00,DamageType:"Projectile"}
execute if score @s seiyou matches 20..29 run data modify storage score_damage: Argument set value {Damage:100.00,DamageType:"Projectile"}
execute if score @s seiyou matches 30.. run data modify storage score_damage: Argument set value {Damage:150.00,DamageType:"Projectile"}

execute if score @s seiyou matches 1..12 as @e[distance=..10,type=#lib:mob,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument
execute if score @s seiyou matches 13..22 as @e[distance=..20,type=#lib:mob,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument
execute if score @s seiyou matches 23.. as @e[distance=..30,type=#lib:mob,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument
