#> asset:mob/2203.eikakubat/data/2.data_set

data remove storage asset: mob



### Passengers
# 鋭角のデータを取得
# 2202.eikaku
data modify storage asset:context id set value 2202
function #asset:mob/get_data
# コウモリを作る
data modify storage _: _.id set value "bat"
data modify storage _: _.Health set value 100
data modify storage _: _.Attributes append value {Name:generic.armor, Base:20}
data modify storage _: _.Attributes append value {Name:generic.max_health, Base:100}
# スポナーから湧かせるための設定
data modify storage asset: mob.custom_spawn_rules set value {sky_light_limit:{min_inclusive:0,max_inclusive:15},block_light_limit:{min_inclusive:0,max_inclusive:15}}
# 乗せる
data modify storage _: _.Passengers append from storage asset: mob
data modify storage asset: mob set from storage _: _
data remove storage _: _
