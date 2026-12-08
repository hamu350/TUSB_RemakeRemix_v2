#> skill:job/archer/radar_vision/check
# レーダーヴィジョン発動(305X)


execute store result score _ TUSB run time query gametime
execute if score @s RadarVision <= _ TUSB run function skill:job/archer/radar_vision/end
