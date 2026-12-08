#> world_manager:personal_locker/open/init
# 


### 個人ロッカーを初期化
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].TUSB.PersonalEnderChest set value [{Items:[]},{Items:[]},{Items:[]},{Items:[]},{Items:[]},{Items:[]},{Items:[]},{Items:[]},{Items:[]}]
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].TUSB.PersonalEnderChest[0].Items set from entity @s EnderItems
