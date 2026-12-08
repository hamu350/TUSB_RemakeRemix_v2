#> skill:job/summoner/fill/cast
# フィール発動


execute at @s run playsound minecraft:entity.enderman.teleport master @a[distance=..32] ~ ~ ~ 2 0.7 0
execute at @s run particle portal ~ ~1 ~ 0 0.5 0 1 200 force


execute if score @s ActivatedSkill matches 6310..6319 as @e[distance=..20,type=#lib:mob,tag=Enemy] run function skill:job/summoner/furea/tp
