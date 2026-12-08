#> skill:job/ninja/katon/
# 火遁を発動させる(206X)


playsound minecraft:entity.zombie.infect master @a[distance=..16] ~ ~ ~ 1 0.5 0

execute unless predicate player_manager:is_sneaking run function skill:job/ninja/katon/apply
execute if predicate player_manager:is_sneaking as @a[distance=..15] at @s run function skill:job/ninja/katon/apply
