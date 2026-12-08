#> skill:job/archer/stakes_fire/shoot
# ステークスファイア付与(320X)


###
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
### MPチェック
function skill:check_mp/

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 3200..3209 run function skill:job/archer/stakes_fire/apply/
