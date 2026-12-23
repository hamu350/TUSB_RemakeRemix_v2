#> skill:job/archer/crazy/act

# summon
execute as @e[tag=Enemy,type=#lib:mob,distance=..10,limit=1,sort=nearest] at @s run function skill:job/archer/crazy/summon

# 演出
playsound item.totem.use master @a[distance=..16] ~ ~ ~ 1 1.2 0
