#> mob_manager:villager/talk_event/pastor/trigger/yes
# 牧師との会話処理(御存知)


scoreboard players reset @s PastorFlag

tellraw @s {"text":"[牧師] これは失礼しました。どうかお気をつけて。"}