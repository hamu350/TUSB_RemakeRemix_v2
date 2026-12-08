#> skill:job/black_mage/mana_refresh/check
# マナリフレッシュをチェックします


scoreboard players remove @s ManaRefresh 1
tellraw @s[scores={ManaRefresh=..-1}] {"text":"マナリフレッシュの効果が切れた。","color":"gold"}
scoreboard players reset @s[scores={ManaRefresh=..-1}] ManaRefresh
