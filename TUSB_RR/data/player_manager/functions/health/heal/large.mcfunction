#> player_manager:health/heal/large
# プレイヤーのHPを大きく回復


effect give @s minecraft:instant_health 1 0 true
scoreboard players remove @s HealCount 4
