#> skill:job/white_mage/dia/throw
# ディアを発動(421X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 4210..4219 anchored eyes positioned ^ ^ ^ anchored feet as @e[distance=..1,type=snowball,sort=nearest,limit=1] run function skill:job/white_mage/dia/apply
