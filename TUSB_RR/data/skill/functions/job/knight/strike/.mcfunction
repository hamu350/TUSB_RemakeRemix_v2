#> skill:job/knight/strike/
# ストライを発動させる(102X)


playsound entity.blaze.death master @a[distance=..16] ~ ~ ~ 1 2 0

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute unless predicate player_manager:is_sneaking run function skill:job/knight/strike/apply
execute if predicate player_manager:is_sneaking as @a[distance=..15] at @s run function skill:job/knight/strike/apply
