#> skill:job/summoner/fill/cast
# フィール発動


playsound entity.bat.takeoff master @a[distance=..32] ~ ~ ~ 2 0.6 0
particle minecraft:wax_off ~ ~ ~ 2 0 2 0 60 force

# 敵がいなければMP返還
execute unless entity @e[distance=..16,tag=Enemy] run scoreboard players operation @s MP += @s MPConsumption

execute if score @s ActivatedSkill matches 6200 align xyz positioned ~0.5 ~ ~0.5 run function skill:job/summoner/fill/place/5
execute if score @s ActivatedSkill matches 6201 align xyz positioned ~0.5 ~ ~0.5 run function skill:job/summoner/fill/place/7
execute if score @s ActivatedSkill matches 6202..6209 align xyz positioned ~0.5 ~ ~0.5 run function skill:job/summoner/fill/place/9

