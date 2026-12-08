#> mob_manager:villager/talk_event/old_shopstaff/augur
# 古い交易島村人に話しかけた時


### 占い師
tag @s add Augur
tag @s add NPC

advancement grant @a[tag=TalkingToOldStaff] only player_manager:talk_event augur
