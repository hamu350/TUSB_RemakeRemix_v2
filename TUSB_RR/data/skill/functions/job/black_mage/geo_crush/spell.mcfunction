#> skill:job/black_mage/geo_crush/spell
# サンダーボルトを詠唱(523X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 5230..5239 run function skill:job/black_mage/geo_crush/cast
