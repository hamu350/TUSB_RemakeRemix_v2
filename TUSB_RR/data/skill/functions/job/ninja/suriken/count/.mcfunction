#> skill:job/ninja/suriken/count/
### 最近投げた手裏剣をカウントする


execute as @a[tag=SurikenCount] at @s run function skill:job/ninja/suriken/count/shift

execute if entity @a[tag=SurikenCount] in minecraft:overworld run schedule function skill:job/ninja/suriken/count/ 1t
