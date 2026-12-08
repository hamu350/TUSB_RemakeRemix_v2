#> world_manager:warp/overworld/unlock_tocult/
# トカルトコルデ入り口のゲートを開放する


execute positioned 203 145 -20 unless entity @a[distance=..5,nbt={Inventory:[{id:"minecraft:lava_bucket",tag:{display:{Name:'{"text":"§4§lコオリトカース"}'}}}]}] run function world_manager:warp/overworld/unlock_tocult/deny
execute positioned 203 145 -20 as @a[distance=..5,nbt={Inventory:[{id:"minecraft:lava_bucket",tag:{display:{Name:'{"text":"§4§lコオリトカース"}'}}}]}] run function world_manager:warp/overworld/unlock_tocult/unlock
