#> mob_manager:gimmic/skill/madfather/premagic
# ホワイトライダーのスキル
me は周囲を切りつけた！
scoreboard objectives add MadfatherSlashCounter dummy
scoreboard players set @e[tag=Madfather] MadfatherSlashCounter 14
effect give @s speed 3 5

execute as @e[scores={MadfatherSlashCounter=1..20}] run function mob_manager:gimmic/skill/madfather/premagic2