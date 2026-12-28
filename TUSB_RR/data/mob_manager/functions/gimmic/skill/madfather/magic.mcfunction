#> mob_manager:gimmic/skill/madfather/magic

# damage
data modify storage score_damage: Argument set value {Damage:300.00,DamageType:"Projectile"}
execute positioned ^ ^ ^1 as @a[distance=..2] run function score_damage:api/attack
# reset
data remove storage score_damage: Argument
    
# 演出
execute anchored eyes run particle sweep_attack ^ ^ ^1 0.8 0.2 0.8 0 3 force @a[distance=..32]
execute anchored eyes run particle crit ^ ^ ^1 0.6 0.4 0.6 0.4 15 force @a[distance=..32]
execute anchored eyes run particle dust 1 0 0 0.5 ^ ^ ^1 0.4 0.1 0.4 0 20 force @a[distance=..32]
playsound minecraft:block.grindstone.use voice @a[distance=..10] ~ ~ ~ 0.6 1.5
playsound minecraft:entity.iron_golem.damage voice @a[distance=..10] ~ ~ ~ 0.5 1.8
playsound minecraft:block.chain.break voice @a[distance=..10] ~ ~ ~ 1.0 1.3
playsound minecraft:entity.zombie.break_wooden_door voice @a[distance=..10] ~ ~ ~ 0.2 1.6

# loop
execute if score @s MadfatherSlashCounter matches 1.. run scoreboard players remove @s MadfatherSlashCounter 1
execute if entity @e[type=minecraft:zombie,tag=Madfather,scores={MadfatherSlashCounter=1..}] run schedule function mob_manager:gimmic/skill/madfather/schedule 2t
