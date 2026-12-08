#> skill:job/summoner/magic_block/break
# 魔法のブロックを消す


execute if entity @s[tag=MagicObsidian] run fill ~ ~ ~ ~ ~ ~ minecraft:air replace minecraft:crying_obsidian

execute if entity @s[tag=MagicEnderChest] run fill ~ ~ ~ ~ ~ ~ minecraft:air replace minecraft:ender_chest

execute if entity @s[tag=MagicPetitBlack] run fill ~ ~ ~ ~ ~ ~ minecraft:air replace minecraft:obsidian

kill @s
