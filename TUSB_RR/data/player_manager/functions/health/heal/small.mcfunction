#> player_manager:health/heal/small
# プレイヤーのHPを少しずつ回復


effect give @s minecraft:regeneration 3 0 true
scoreboard players remove @s HealCount 1
