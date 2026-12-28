#> world_manager:area/move/check_item/
# エリア移動した時のアイテム持ち込み判定
### エリア処理持ち込み判定 BringItemError 
scoreboard players set @s[tag=IgnoreEnderChest] EnderChestOpened 0
tag @s[tag=IgnoreEnderChest] remove IgnoreEnderChest

### テーブルマウンテンに移動した時
# アイテム検知
tag @s[scores={AreaChangeFlag=11},nbt={Inventory:[{}]}] add BringItemError
tag @s[scores={AreaChangeFlag=11,EnderChestOpened=1..},nbt={EnderItems:[{}]}] add BringItemError

tellraw @s[scores={AreaChangeFlag=11},tag=BringItemError] [{"text":"エンダーチェスト・個人ロッカー０番内を含む","color":"red","bold":true},"\n",{"text":"アイテム持ち込み禁止エリアです！","color":"red","bold":true}]
tp @s[scores={AreaChangeFlag=11},tag=BringItemError] 2 32 125 180 0
tp @s[scores={AreaChangeFlag=11},tag=NotCaptureIsland] 2 32 125 180 0

### ネザーアスレチックに移動した時
tag @s[scores={AreaChangeFlag=-90},nbt={Inventory:[{}]}] add BringItemError
tp @s[scores={AreaChangeFlag=-90},tag=BringItemError] 1.0 22.5 27.5 180 -20
tellraw @s[scores={AreaChangeFlag=-90},tag=BringItemError] {"text":"アイテム持ち込み禁止エリアです！","color":"red","bold":true}

### 持ち込み判定処理終わり
scoreboard players set @s[tag=BringItemError] AreaChangeFlag -999
tag @s[tag=BringItemError] remove BringItemError
tag @s[tag=NotCaptureIsland] remove NotCaptureIsland
