#> skill:job/archer/radar_vision/check2
# レーダーヴィジョン発動(305X)


execute store result score _ TUSB run time query gametime
execute as @a[tag=RadarVision] if score @s RadarVision < _ TUSB at @s run function skill:job/archer/radar_vision/end2
