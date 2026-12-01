#> mob_manager:gimmic/skill/infinity_boss/neo/
#分岐

me は§2§k?§r§2再臨：嘗テノ英雄§k?§rを唱えた！

# 最大体力と現在体力を取得して体力半分か判定
execute store result score _ TUSB run bossbar get infinity_boss max
execute store result score @s HP run data get entity @s AbsorptionAmount 2
execute unless score _ TUSB >= @s HP run function mob_manager:gimmic/skill/infinity_boss/neo/above_half
execute if score _ TUSB >= @s HP run function mob_manager:gimmic/skill/infinity_boss/neo/under_half/
