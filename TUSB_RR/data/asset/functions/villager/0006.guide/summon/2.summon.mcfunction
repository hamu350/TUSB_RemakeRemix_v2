#> asset:villager/0006.guide/summon/2.summon

# まず取引情報を取得します
function asset:villager/0006.guide/trade_info/2.trade_info
# 次にnbtを色々設定します
data modify storage asset: villager merge value {id:"villager",NoAI:true,Invulnerable:true,Tags:["TypeChecked","SystemEntity"],Brain: {memories: {}}, HurtByTimestamp: 38886, Attributes: [{Base: 1.0d, Name: "minecraft:generic.knockback_resistance"}, {Base: 100.0d, Name: "minecraft:generic.max_health"}, {Base: 48.0d, Modifiers: [{Amount: 0.04794566974076929d, Operation: 1, UUID: [I; 1074212677, -680833575, -1182582145, 114388383], Name: "Random spawn bonus"}], Name: "minecraft:generic.follow_range"}, {Base: 0.03d, Name: "minecraft:generic.movement_speed"}, {Base: 0.0d, Name: "minecraft:generic.armor_toughness"}, {Base: 0.0d, Name: "minecraft:generic.armor"}], FoodLevel: 0b, Invulnerable: 1b, FallFlying: 0b, ForcedAge: 0, Gossips: [], PortalCooldown: 0, AbsorptionAmount: 0.0f, LastRestock: 0L, FallDistance: 0.0f, DeathTime: 0s, Xp: 150, LastGossipDecay: 10581851L, HandDropChances: [0.085f, 0.0f], PersistenceRequired: 0b, Tags: ["TypeChecked", "NewShopStaff", "ShieldTried"], Age: 0, Motion: [1.1290927359169529E-4d, -0.0784000015258789d, -4.178484341823341E-5d], Health: 100.0f, LeftHanded: 0b, Air: 300s, OnGround: 1b, Rotation: [249.6933f, 0.0f], HandItems: [{}, {}], RestocksToday: 0, ArmorDropChances: [0.085f, 0.085f, 0.085f, 0.085f], CustomName: '{"text":"§9§lガイド"}', Pos: [-54.50014037883722d, 24.0625d, 9.87009629309799d], Fire: -1s, ArmorItems: [{}, {}, {}, {id: "minecraft:player_head", Count: 1b}], CanPickUpLoot: 1b, VillagerData: {profession: "minecraft:cleric", level: 100, type: "minecraft:plains"}, HurtTime: 0s, Inventory: [], CustomNameVisible: 1b}

data modify storage util: in set from storage asset: villager
function #util:spawn
