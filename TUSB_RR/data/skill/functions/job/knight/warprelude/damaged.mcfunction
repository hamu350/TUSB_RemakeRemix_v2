#> skill:job/knight/warprelude/damaged

# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 1260..1269 run function skill:job/knight/warprelude/heal

advancement revoke @s only skill:trigger/knight/warprelude/damaged
