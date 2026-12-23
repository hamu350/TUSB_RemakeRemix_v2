#> skill:job/ninja/choyaku/triggered
# 跳躍を発動(222X)

# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 2250..2259 run function skill:job/ninja/seiyou/apply
