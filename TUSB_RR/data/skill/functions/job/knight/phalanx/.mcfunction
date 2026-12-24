#> skill:job/knight/phalanx/
# ファランクスを発動させる(100X)
playsound minecraft:block.anvil.use master @a[distance=..16] ~ ~ ~ 1 1.4 0

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute unless predicate player_manager:is_sneaking run function skill:job/knight/phalanx/apply
execute if predicate player_manager:is_sneaking as @a[distance=..16] run function skill:job/knight/phalanx/apply
