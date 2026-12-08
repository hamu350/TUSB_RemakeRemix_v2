#> world_manager:dimension/skylands/hopper/
# ホッパー島の吸い込みギミック


### ホッパーのカウントを進める
execute store result storage tusb_remake: hopper_count int 0.9999999999 run data get storage tusb_remake: hopper_count
### 時間になってたら作動！！
execute if data storage tusb_remake: {hopper_count:0} run function world_manager:dimension/skylands/hopper/transport
