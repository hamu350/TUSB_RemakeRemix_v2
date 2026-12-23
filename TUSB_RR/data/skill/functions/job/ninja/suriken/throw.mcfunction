#> skill:job/ninja/suriken/throw
# 手裏剣を発動(220X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 2200..2209 anchored eyes positioned ^ ^ ^ anchored feet at @e[distance=..1,type=snowball,sort=nearest,limit=1] run function skill:job/ninja/suriken/apply
