#> skill:job/ninja/tsuremai/hit
# 連舞を発動(221X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 2210..2219 run function skill:job/ninja/tsuremai/apply
