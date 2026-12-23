#> world_manager:dimension/tocult/process/damage
#
# 
#
# @within function world_manager:dimension/tocult/process/

data modify storage score_damage: Argument set value {Damage:0,EPF:0,BypassArmor:true,BypassResistance:true,Type:"None",DisableParticle:true}
execute store result storage score_damage: Argument.Damage double 0.1 run data get entity @s Health
data modify storage score_damage: Argument set value {Damage:12,BypassArmor:true,Type:"None",BypassResistance:false,DisableParticle:true}
function score_damage:api/attack
data remove storage score_damage: Argument
playsound minecraft:entity.player.hurt_freeze player @a[distance=..16] ~ ~ ~ 0.5 1
