#> mob_manager:entity/baby_animal
#
# 子供の動物ならEnemyを消す
#
# @within function mob_manager:entity/type_check

execute store result score @s _ run data get entity @s Age
execute if score @s _ matches ..-1 run tag @s remove Enemy
execute if score @s _ matches ..-1 run tag @s add Animal
scoreboard players reset @s _
