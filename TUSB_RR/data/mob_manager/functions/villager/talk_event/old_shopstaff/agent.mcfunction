#> mob_manager:villager/talk_event/old_shopstaff/agent
# 古い交易島村人に話しかけた時


### エージェント
tag @s add Agent
tag @s add NPC

advancement grant @a[tag=TalkingToOldStaff] only player_manager:talk_event agent
