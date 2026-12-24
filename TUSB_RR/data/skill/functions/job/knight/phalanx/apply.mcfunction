#> skill:job/knight/phalanx/apply
# ファランクスをかける

particle crit ~ ~0.5 ~ 0.5 0.5 0.5 0 30 force @a[distance=..16]

# 60秒間付与
scoreboard players set @s Phalanx 61

# 防具値を付与
attribute @s minecraft:generic.armor modifier remove 0-0-c2-0-1
execute if score _ ActivatedSkill matches 1000 run attribute @s minecraft:generic.armor modifier add 0-0-c2-0-1 "ファランクスⅠ" 10 add
execute if score _ ActivatedSkill matches 1001 run attribute @s minecraft:generic.armor modifier add 0-0-c2-0-1 "ファランクスⅡ" 10 add
execute if score _ ActivatedSkill matches 1002 run attribute @s minecraft:generic.armor modifier add 0-0-c2-0-1 "ファランクスⅢ" 20 add
execute if score _ ActivatedSkill matches 1003..1009 run attribute @s minecraft:generic.armor modifier add 0-0-c2-0-1 "ファランクスⅣ" 20 add

execute if score _ ActivatedSkill matches 1000 run effect give @s minecraft:resistance 60 0
execute if score _ ActivatedSkill matches 1001 run effect give @s minecraft:resistance 60 1
execute if score _ ActivatedSkill matches 1002 run effect give @s minecraft:resistance 90 1
execute if score _ ActivatedSkill matches 1003..1009 run effect give @s minecraft:resistance 120 1

function skill:job/knight/phalanx/loop
