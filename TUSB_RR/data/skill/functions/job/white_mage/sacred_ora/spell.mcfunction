#> skill:job/white_mage/sacred_ora/spell

# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 4260..4269 run function skill:job/white_mage/sacred_ora/cast
