#> player_manager:inventory_event/item_replace/old_can_place_on_all
# 古いCanPlaceOnを修正

data modify storage player_item_tuner: result.merge set value {tag:{CanPlaceOn: ["#minecraft:all"]}}
function #player_item_tuner:merge/inventory
