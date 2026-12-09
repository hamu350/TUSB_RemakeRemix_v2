#> mob_manager:boss/infinity_boss/makeup/2.loop
#
# 

# 1
execute if score Count MakeupTick.B matches 1 run data modify storage remake_remix: boss.infinity_boss.CountDown set value 5
execute if score Count MakeupTick.B matches 1 run tag @a[distance=..64] add InfinityBossBattle

# 2
execute as @a[distance=..64] at @s if score Count MakeupTick.B matches 2 run function mob_manager:boss/infinity_boss/makeup/sound.1

# 82
execute as @a[distance=..64] if score Count MakeupTick.B matches 82 run tellraw @s [{"translate":"%1$sはきたるべき戦いに備えた。","color":"#ff0000","bold":true,"obfuscated":false,"with":[{"selector":"@s"}]}]

data modify storage remake_remix: boss.infinity_boss.BountDown set value 5

# 102
execute as @a[distance=..64] at @s if score Count MakeupTick.B matches 102 run function mob_manager:boss/infinity_boss/makeup/3.countdown

# 122
execute as @a[distance=..64] at @s if score Count MakeupTick.B matches 122 run function mob_manager:boss/infinity_boss/makeup/3.countdown

# 142
execute as @a[distance=..64] at @s if score Count MakeupTick.B matches 142 run function mob_manager:boss/infinity_boss/makeup/3.countdown

# 162
execute as @a[distance=..64] at @s if score Count MakeupTick.B matches 162 run function mob_manager:boss/infinity_boss/makeup/3.countdown

# 182
execute as @a[distance=..64] at @s if score Count MakeupTick.B matches 182 run function mob_manager:boss/infinity_boss/makeup/3.countdown

# 202
execute as @a[distance=..64] at @s if score Count MakeupTick.B matches 202 run function mob_manager:boss/infinity_boss/makeup/sound.2

# 202..242
execute if score Count MakeupTick.B matches 202..242 positioned ~ ~2 ~ run function mob_manager:boss/infinity_boss/makeup/particle

schedule function mob_manager:boss/infinity_boss/makeup/1 1t
