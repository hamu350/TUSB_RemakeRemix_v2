#> skill:job/knight/nagashi_giri/hit
# 流し斬りを発動(120X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 1200..1209 as @e[distance=..5,type=#lib:mob,tag=Enemy,nbt={HurtTime:10s},sort=nearest,limit=1] at @s run function skill:job/knight/nagashi_giri/apply
