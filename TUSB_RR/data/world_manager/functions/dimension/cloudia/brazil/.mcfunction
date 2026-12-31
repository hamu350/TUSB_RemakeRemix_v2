#> world_manager:dimension/cloudia/brazil/
# ブラジルに入った時
function #oh_my_dat:please
### チュートリアル満たしてないなら警告
execute unless data storage oh_my_dat: _[-4][-4][-4][-4].[-4][-4][-4][-4].TUSB{tutorial:[I;1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20]} run function world_manager:dimension/cloudia/brazil/caution
### チュートリアルクリア済ならワープ
execute if data storage oh_my_dat: _[-4][-4][-4][-4].[-4][-4][-4][-4].TUSB{tutorial:[I;1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20]} run function world_manager:dimension/cloudia/brazil/warp

advancement revoke @s only world_manager:brazil
