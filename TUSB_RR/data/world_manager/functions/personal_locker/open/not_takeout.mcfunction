#> world_manager:personal_locker/open/not_takeout
#
# 持ち帰り不可

data modify storage player_item_tuner: condition.if set value {tag:{NotTakeout:true}} 
data modify storage player_item_tuner: result.set set value {id:"minecraft:black_stained_glass_pane",tag:{display:{Name:'{"text":"持ち出し禁止アイテムの末路","color":"red","italic":"false"}'},ForceVanishing:true}}
function #player_item_tuner:modify/enderchest
