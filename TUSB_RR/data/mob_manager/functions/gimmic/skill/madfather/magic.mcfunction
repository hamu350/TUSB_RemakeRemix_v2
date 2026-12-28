#> mob_manager:gimmic/skill/madfather/magic
# ホワイトライダーのスキル
execute at @e[tag=Madfather] positioned ^ ^ ^1 as @a[distance=..2] run damage @s 300 mob_attack by @e[tag=Madfather,limit=1]
execute at @e[tag=Madfather] anchored eyes run particle sweep_attack ^ ^2 ^1 0.8 0.2 0.8 0 3 force
execute at @e[tag=Madfather] anchored eyes run particle crit ^ ^2 ^1 0.6 0.4 0.6 0.4 15 force
execute at @e[tag=Madfather] anchored eyes run particle dust 1 0 0 0.5 ^ ^2 ^1 0.4 0.1 0.4 0 20 force
execute at @e[tag=Madfather] run playsound minecraft:block.grindstone.use voice @a[distance=..10] ~ ~ ~ 0.6 1.5
execute at @e[tag=Madfather] run playsound minecraft:entity.iron_golem.damage voice @a[distance=..10] ~ ~ ~ 0.5 1.8
execute at @e[tag=Madfather] run playsound minecraft:block.chain.break voice @a[distance=..10] ~ ~ ~ 1.0 1.3
execute at @e[tag=Madfather] run playsound minecraft:entity.zombie.break_wooden_door voice @a[distance=..10] ~ ~ ~ 0.2 1.6
execute as @e[scores={MadfatherSlashCounter=1..20}] run scoreboard players remove @s MadfatherSlashCounter 1
execute as @e[scores={MadfatherSlashCounter=1..20}] run function mob_manager:gimmic/skill/madfather/premagic2