#> close_detector:open/
# close_detectorの上書き用ファイル

data modify storage close_detector: new_inventory set from entity @s Inventory

# 束縛の呪いを削除
execute unless data storage close_detector: new_inventory[{Slot:103b}] run item replace entity @s armor.head with minecraft:stone_button{CloseDetectorItem:true,display:{Name:'"CloseDetectorItem"'},AttributeModifiers:[],Enchantments:[{id:"minecraft:vanishing_curse",lvl:1s}]}

data modify storage player_item_tuner: condition set value {if:{Slot:103b}}
data modify storage player_item_tuner: result set value {merge:{tag:{CloseDetector:true}}}
execute store result storage player_item_tuner: result.merge.tag.CloseDetector byte 1 unless data storage close_detector: new_inventory[{Slot:103b}].tag{CloseDetector:true}
function #player_item_tuner:merge/inventory

function #oh_my_dat:please

data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CloseDetector.Inventory set from entity @s Inventory

data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].close_detector.skip set value 0

function #close_detector:on_opened
