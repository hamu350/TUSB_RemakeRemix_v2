#> player_manager:block_interact/button_event/push_button
# ボタンを押したら呼ばれるよ


### パターン６のリセット
execute if entity @s[x=-470,y=59,z=1188,dx=21,dy=32,dz=31,nbt={Dimension:"minecraft:the_nether"}] run function world_manager:dimension/nether/athletic/pattern6/reset

advancement revoke @s only player_manager:block_interact/push_button
