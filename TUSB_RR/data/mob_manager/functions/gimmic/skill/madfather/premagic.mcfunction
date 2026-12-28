#> mob_manager:gimmic/skill/madfather/premagic

me は周囲を切りつけた！

# 2tごとに発動
scoreboard players set @s MadfatherSlashCounter 14

effect give @s speed 3 5

schedule function mob_manager:gimmic/skill/madfather/schedule 2t
