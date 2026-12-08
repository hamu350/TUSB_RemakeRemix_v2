#> skill:job/black_mage/thunder_bolt/spell
# サンダーボルトを詠唱(522X)


###
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
### MPチェック
function skill:check_mp/

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 5220..5229 run function skill:job/black_mage/thunder_bolt/ready
