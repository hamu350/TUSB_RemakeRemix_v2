#> mob_manager:boss/game_master/makeup/2.loop
#
# 

# 1
execute if score Count MakeupTick.C matches 1 run data modify storage remake_remix: boss.game_master.CountDown set value 5
execute if score Count MakeupTick.B matches 1 run tag @a[distance=..64] add GameMasterBattle
# 2
execute as @a[distance=..64] at @s if score Count MakeupTick.C matches 2 run function mob_manager:boss/game_master/makeup/sound.1

# 82
execute as @a[distance=..64] if score Count MakeupTick.C matches 82 run tellraw @s [{"translate":"%1$sはきたるべき戦いに備えた。","color":"#ff0000","bold":true,"obfuscated":false,"with":[{"selector":"@s"}]}]

data modify storage remake_remix: boss.game_master.CountDown set value 5

# 102
execute as @a[distance=..64] at @s if score Count MakeupTick.C matches 102 run function mob_manager:boss/game_master/makeup/3.countdown

# 122
execute as @a[distance=..64] at @s if score Count MakeupTick.C matches 122 run function mob_manager:boss/game_master/makeup/3.countdown

# 142
execute as @a[distance=..64] at @s if score Count MakeupTick.C matches 142 run function mob_manager:boss/game_master/makeup/3.countdown

# 162
execute as @a[distance=..64] at @s if score Count MakeupTick.C matches 162 run function mob_manager:boss/game_master/makeup/3.countdown

# 182
execute as @a[distance=..64] at @s if score Count MakeupTick.C matches 182 run function mob_manager:boss/game_master/makeup/3.countdown

# 202
execute as @a[distance=..64] at @s if score Count MakeupTick.C matches 202 run function mob_manager:boss/game_master/makeup/sound.2

# 202..242
execute if score Count MakeupTick.C matches 202..242 positioned ~ ~1 ~ run function mob_manager:boss/game_master/makeup/particle

# 再帰
schedule function mob_manager:boss/game_master/makeup/1 1t
