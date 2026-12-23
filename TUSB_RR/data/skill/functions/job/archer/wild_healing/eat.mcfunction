#> skill:job/archer/wild_healing/eat
# ワイルドヒーリング発動(322X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 3220..3229 run function skill:job/archer/wild_healing/apply
