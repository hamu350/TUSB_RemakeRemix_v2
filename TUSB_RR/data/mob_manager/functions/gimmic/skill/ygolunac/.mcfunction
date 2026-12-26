#> mob_manager:gimmic/skill/ygolunac/

# TP & add Ygolunac.A
# Skill & remove Ygolunac.A & add Ygolunac.B
# remove Ygolunac.B TP & add Ygolunac.A ...

tag @s[tag=Ygolunac.B] remove Ygolunac.B

execute if entity @s[tag=!Ygolunac.A] run function mob_manager:gimmic/skill/ygolunac/tp
execute if entity @s[tag=Ygolunac.A] run function mob_manager:gimmic/skill/ygolunac/weakening

tag @s[tag=!Ygolunac.B] add Ygolunac.A
