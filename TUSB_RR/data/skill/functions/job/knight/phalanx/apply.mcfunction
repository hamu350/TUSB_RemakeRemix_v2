#> skill:job/knight/phalanx/apply
# ファランクスをかける


execute if score _ ActivatedSkill matches 1000 run effect give @s minecraft:resistance 60 0
execute if score _ ActivatedSkill matches 1001 run effect give @s minecraft:resistance 60 1
execute if score _ ActivatedSkill matches 1002 run effect give @s minecraft:resistance 60 2
execute if score _ ActivatedSkill matches 1003..1009 run effect give @s minecraft:resistance 60 3

particle crit ~ ~0.5 ~ 0.5 0.5 0.5 0 30 force
