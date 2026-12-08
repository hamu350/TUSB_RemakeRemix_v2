#> skill:job/knight/shinku_giri/check
# 真空斬りを発動(122X)


###
execute if score @s CurrentMode matches 1220..1229 if predicate lib:has_sword if score @s ShinkuGiri matches 1..10 run function skill:job/knight/shinku_giri/triggered

scoreboard players reset @s ShinkuGiri

advancement revoke @s only skill:trigger/knight/shinku_giri/check
