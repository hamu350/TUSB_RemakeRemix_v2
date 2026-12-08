#> mob_manager:villager/talk_event/agent/
# エージェントとの会話


### エージェント
### 最初の会話
execute unless entity @s[tag=AgentOK] run function mob_manager:villager/talk_event/agent/1
### 転送の会話
execute if entity @s[tag=AgentOK] run function mob_manager:villager/talk_event/agent/2/
