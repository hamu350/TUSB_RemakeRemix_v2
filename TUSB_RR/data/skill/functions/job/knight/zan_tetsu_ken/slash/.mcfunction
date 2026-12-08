#> skill:job/knight/zan_tetsu_ken/slash/
# 斬鉄剣の対象を斬る


execute store result score _ TUSB run time query gametime
execute as @e[tag=ZantetsuPoint] if score @s TUSB = _ TUSB at @s as @e[distance=..10,type=#lib:mob,tag=Enemy] at @s run function skill:job/knight/zan_tetsu_ken/slash/target

execute as @e[tag=ZantetsuPoint] if score @s TUSB <= _ TUSB run kill @s
