#> skill:job/black_mage/mana_refresh/
# マナリフレッシュを発動させる(504X)


playsound block.portal.trigger master @a[distance=..16] ~ ~100 ~ 0.1 2 0.4

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute unless predicate player_manager:is_sneaking run function skill:job/black_mage/mana_refresh/apply
execute if predicate player_manager:is_sneaking as @a[distance=..15] at @s run function skill:job/black_mage/mana_refresh/apply
