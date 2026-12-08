#> mob_manager:villager/talk_event/agent/2/
# エージェントとの会話２


## アイテムを持ってたらお断り
execute if entity @s[nbt={Inventory:[{}]}] run function mob_manager:villager/talk_event/agent/2/refuse
execute unless entity @s[nbt={Inventory:[{}]}] run function mob_manager:villager/talk_event/agent/2/accept
