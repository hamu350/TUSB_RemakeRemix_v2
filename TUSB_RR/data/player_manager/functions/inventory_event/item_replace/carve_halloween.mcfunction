#> player_manager:inventory_event/item_replace/carve_halloween
# ハロウィンヘッドをくりぬいてかぶれるようにする


data modify storage player_item_tuner: condition.if set value {id:"minecraft:pumpkin",tag:{display: {Name: '{"text":"§6§lハロウィンヘッド"}'}}}
data modify storage player_item_tuner: result.merge set value {id:"minecraft:carved_pumpkin"}
function #player_item_tuner:modify/inventory
