#> mob_manager:villager/talk_event/farmer/
# 農家との会話


### 農家
## 10分未満ならOK
execute as @e[distance=..6,tag=VillagerMeal,scores={Freshness=-9..}] run function mob_manager:villager/talk_event/farmer/ok
## 10分以上ならNG
execute as @e[distance=..6,tag=VillagerMeal,scores={Freshness=..-10}] run function mob_manager:villager/talk_event/farmer/ng
