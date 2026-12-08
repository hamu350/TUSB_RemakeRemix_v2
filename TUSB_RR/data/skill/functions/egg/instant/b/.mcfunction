#> skill:egg/instant/b/
# サファイアの即時スキルを使う


execute at @e[distance=..7,tag=SkillEgg,tag=Instant,tag=Sapphire,limit=1] run function skill:egg/instant/b/invoke

advancement revoke @s only skill:egg/instant/b
