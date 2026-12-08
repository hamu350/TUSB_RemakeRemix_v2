#> mob_manager:gimmic/skill/pale_rider/magic/
# ペイルライダーのスキル


me はペストクロップを唱えた！
execute as @a[distance=..32,nbt={ActiveEffects:[{Id:19}]}] at @s run function mob_manager:gimmic/skill/pale_rider/magic/effect
playsound entity.ravager.celebrate master @a[distance=..32] ~ ~ ~ 1 1.8 1
