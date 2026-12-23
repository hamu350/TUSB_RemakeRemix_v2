#> skill:job/knight/musou/slash/target

### ダメージを与える
data modify storage score_damage: Argument set value {Damage:900.00,DamageType:"Projectile"}
function score_damage:api/attack
data remove storage score_damage: Argument

execute as @e[distance=..30,type=#lib:mob,tag=Enemy,limit=10] at @s run particle witch ~ ~1 ~ 0.2 4 0.2 3 20 force
execute as @e[distance=..30,type=#lib:mob,tag=Enemy,limit=3] at @s run playsound item.trident.thunder master @a[distance=..16] ~ ~ ~ 0.2 2 0

particle minecraft:crit ~ ~1 ~ 0.1 0.2 0.1 1 10 force
playsound minecraft:entity.zombie.attack_iron_door master @a[distance=..16] ~ ~ ~ 1 2 0

