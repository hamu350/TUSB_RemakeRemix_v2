#> skill:job/black_mage/mazikaru/player

# 敵の数 * 20 + 40 = MP回復
execute at @s store result score @s mazikaru if entity @e[type=#lib:mob,tag=Enemy,distance=..8,limit=10]
scoreboard players set _ TUSB 20
scoreboard players operation @s mazikaru *= _ TUSB
scoreboard players add @s mazikaru 40
scoreboard players operation @s MP += @s mazikaru
# 超過防止
scoreboard players operation @s MP < @s MPMax

# MP回復 / 10 = HealCount
scoreboard players set _ TUSB 10
scoreboard players operation @s mazikaru /= _ TUSB
scoreboard players operation @s HealCount += @s mazikaru
