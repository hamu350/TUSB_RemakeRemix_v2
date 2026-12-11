#> asset:mob/2422/data/2.data_set
data remove storage asset: mob

### idを設定
data modify storage asset: mob.id set value "puffierfish"

### 体力等nbtを設定
# 体力
data modify storage asset: mob.Health set value 120
# デスポーンするか(trueでしない)
data modify storage asset: mob.PersistenceRequired set value false
# 名前
data modify storage asset: mob.CustomName set value '{"text":"バンパー河豚+"}'

### Attributes
# 最大体力
data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:120}

# 1
data modify storage asset: mob.Passengers append from storage asset: mob
# 2
data modify storage asset: mob.Passengers append from storage asset: mob.Passengers[]
# 4
data modify storage asset: mob.Passengers append from storage asset: mob.Passengers[]
# 8
data modify storage asset: mob.Passengers append from storage asset: mob.Passengers[]
# 16
data modify storage asset: mob.Passengers append from storage asset: mob.Passengers[]
# 32
data modify storage asset: mob.Passengers append from storage asset: mob.Passengers[]

data modify storage _: _ set from storage asset: mob
data modify storage asset: mob set value {DeathTime:19, Health: 0.0f, Silent: 1b, id: "minecraft:villager"}
data modify storage asset: mob.Passengers append from storage _: _
data remove storage _: _
