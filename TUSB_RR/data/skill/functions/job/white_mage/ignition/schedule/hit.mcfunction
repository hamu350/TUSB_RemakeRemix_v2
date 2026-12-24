#> skill:job/white_mage/ignition/schedule/hit

### マルチヒット防止のエフェクト
effect give @s minecraft:saturation 10 127 true

# damage
data modify storage score_damage: Argument set value {Damage:1000.00,DamageType:"None"}
execute as @e[distance=..15,sort=nearest,limit=5,type=#lib:undead,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument

data modify storage score_damage: Argument set value {Damage:600.00,DamageType:"None"}
execute as @e[distance=..15,sort=nearest,limit=5,type=#lib:living,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument

# 演出
playsound block.fire.extinguish master @a[distance=..32] ~ ~ ~ 2 2 0
playsound minecraft:entity.zombie.infect master @a[distance=..32] ~ ~ ~ 2 2 0
particle firework ~ ~1 ~ 1 1 1 0.25 20 force @a[distance=..32]
particle flame ~ ~1 ~ 1 1 1 0.25 20 force @a[distance=..32]
