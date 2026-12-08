#> skill:job/archer/radar_vision/end
# レーダーヴィジョン発動(305X)


tp @s ~ ~30 ~
execute in minecraft:overworld run schedule function skill:job/archer/radar_vision/check2 2t
