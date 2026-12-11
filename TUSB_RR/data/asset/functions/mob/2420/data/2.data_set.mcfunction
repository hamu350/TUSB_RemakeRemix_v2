#> asset:mob/2420/data/2.data_set
data remove storage asset: mob

### idを設定
data modify storage asset: mob.id set value "minecraft:pufferfish"

# 名前
data modify storage asset: mob.CustomName set value '{"text":"タワー河豚"}'

# 乗っけまくります
# 2
data modify storage asset: mob.Passengers append from storage asset: mob
# 4
data modify storage asset: mob.Passengers[0].Passengers append from storage asset: mob
# 8
data modify storage asset: mob.Passengers[0].Passengers[0].Passengers[0].Passengers append from storage asset: mob
# 16
data modify storage asset: mob.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers append from storage asset: mob