#> mob_manager:villager/talk_event/old_shopstaff/pastor
# 古い交易島村人に話しかけた時


### 牧師
tag @s add Pastor
tag @s add NPC

advancement grant @a[tag=TalkingToOldStaff] only player_manager:talk_event pastor
