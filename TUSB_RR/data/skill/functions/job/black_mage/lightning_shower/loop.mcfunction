#> skill:job/black_mage/lightning_shower/loop

# enemy
execute at @e[tag=Shower] as @e[distance=..10,type=#lib:mob,tag=Enemy] at @s run function skill:job/black_mage/lightning_shower/damage

# loop
execute if entity @e[tag=Shower] run schedule function skill:job/black_mage/lightning_shower/loop 10t
