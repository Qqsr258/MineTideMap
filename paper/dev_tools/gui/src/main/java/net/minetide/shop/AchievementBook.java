package net.minetide.shop;

import java.util.*;
import org.bukkit.Material;

/** Shared by the journal, personal gallery, profile and title line. */
final class AchievementBook {
    enum Group {
        CAREER("矿工生涯","Career",Material.IRON_PICKAXE),
        COMBAT("战斗大师","Combat Master",Material.DIAMOND_SWORD),
        MINING("矿业巨头","Mining Tycoon",Material.EMERALD),
        FORGE("冶金工艺","Metallurgy",Material.ANVIL),
        ENGINEERING("机械工程","Mechanical Engineering",Material.COMPARATOR),
        WAVE("怪潮猎人","Wave Hunter",Material.ROTTEN_FLESH),
        EXPLORE("深地探险","Deep Exploration",Material.COMPASS),
        SECRET("秘密档案","Secret Files",Material.ECHO_SHARD);
        final String zh,en;
        final Material icon;
        Group(String zh,String en,Material icon){this.zh=zh;this.en=en;this.icon=icon;}
        String name(boolean chinese){return chinese?zh:en;}
    }
    record Entry(String id, Group group, Material icon, boolean hidden, int goal,
                 String zh, String en, String detailZh, String detailEn){
        String name(boolean chinese){return chinese?zh:en;}
        String description(boolean chinese){return chinese?detailZh:detailEn;}
        String track(){
            if(id.endsWith("_iii"))return id.substring(0,id.length()-4);
            if(id.endsWith("_ii"))return id.substring(0,id.length()-3);
            return id;
        }
    }
    static final List<Entry> ALL=List.of(
        new Entry("first_win",Group.CAREER,Material.GOLDEN_HELMET,false,1,
            "首胜","First Win","赢得第一场正式对局。","Win your first competitive match."),
        new Entry("apprentice",Group.CAREER,Material.STONE_PICKAXE,false,1,
            "学徒矿工","Apprentice","累计赢得 5 场正式对局。","Win 5 competitive matches."),
        new Entry("intermediate_miner",Group.CAREER,Material.IRON_PICKAXE,false,1,
            "中级矿工","Intermediate Miner","累计赢得 10 场正式对局。","Win 10 competitive matches."),
        new Entry("master_miner",Group.CAREER,Material.NETHERITE_PICKAXE,false,1,
            "大师矿工","Master Miner","累计赢得 50 场正式对局。","Win 50 competitive matches."),
        new Entry("battle_hardened",Group.COMBAT,Material.IRON_SWORD,false,500,
            "身经百战 I","Battle-Hardened I","在正式对局中累计对敌方玩家造成 500 点有效伤害。","Deal 500 points of effective damage to enemy players across competitive matches."),
        new Entry("battle_hardened_ii",Group.COMBAT,Material.IRON_SWORD,false,2000,
            "身经百战 II","Battle-Hardened II","在正式对局中累计对敌方玩家造成 2000 点有效伤害。","Deal 2000 points of effective damage to enemy players across competitive matches."),
        new Entry("battle_hardened_iii",Group.COMBAT,Material.IRON_SWORD,false,5000,
            "身经百战 III","Battle-Hardened III","在正式对局中累计对敌方玩家造成 5000 点有效伤害。","Deal 5000 points of effective damage to enemy players across competitive matches."),
        new Entry("massacre",Group.COMBAT,Material.IRON_SWORD,false,1,
            "杀人如麻","Massacre","在一局中累计击杀敌方玩家 15 次。","Get 15 enemy player kills in one match."),
        new Entry("watchout_above",Group.COMBAT,Material.MACE,false,1,
            "小心头顶","Watchout Above","在正式对局中用重锤击杀一名敌方玩家。","Kill an enemy player with a mace during a competitive match."),
        new Entry("haunting_the_mine",Group.COMBAT,Material.SOUL_LANTERN,false,1,
            "矿洞闹鬼","Haunting the Mine","在一局中阵亡 15 次。","Die 15 times in one match."),
        new Entry("veteran_hauler",Group.MINING,Material.CHEST_MINECART,false,100,
            "老运输工 I","Veteran Hauler I","在正式对局中累计将自己亲自挖出的 100 个绿宝石存入己方仓库。","Mine and personally deposit 100 emeralds in your team vault across competitive matches."),
        new Entry("veteran_hauler_ii",Group.MINING,Material.CHEST_MINECART,false,250,
            "老运输工 II","Veteran Hauler II","在正式对局中累计将自己亲自挖出的 250 个绿宝石存入己方仓库。","Mine and personally deposit 250 emeralds in your team vault across competitive matches."),
        new Entry("veteran_hauler_iii",Group.MINING,Material.CHEST_MINECART,false,1000,
            "老运输工 III","Veteran Hauler III","在正式对局中累计将自己亲自挖出的 1000 个绿宝石存入己方仓库。","Mine and personally deposit 1000 emeralds in your team vault across competitive matches."),
        new Entry("crazy_miner",Group.MINING,Material.EMERALD_BLOCK,false,1,
            "疯狂矿工","Crazy Miner","在一局中亲自挖出并运回己方队库 20 个绿宝石。","Mine 20 emeralds yourself and deposit them in your team vault in one match."),
        new Entry("special_delivery",Group.MINING,Material.EMERALD,false,1,
            "这颗我来送","Special Delivery","在同一场正式对局中拾起队友阵亡时掉落的绿宝石，并亲自将其中至少 1 个存入己方仓库。","Pick up emeralds dropped when a teammate dies and bank at least one yourself in the same competitive match."),
        new Entry("smiths_regular",Group.FORGE,Material.ANVIL,false,20,
            "铁匠的熟客 I","Smith’s Regular I","在正式对局中让铁匠完成自己的 20 笔升材或附魔订单。","Have the smith complete 20 equipment upgrades or enchantments for you in competitive matches."),
        new Entry("smiths_regular_ii",Group.FORGE,Material.ANVIL,false,100,
            "铁匠的熟客 II","Smith’s Regular II","在正式对局中让铁匠完成自己的 100 笔升材或附魔订单。","Have the smith complete 100 equipment upgrades or enchantments for you in competitive matches."),
        new Entry("smiths_regular_iii",Group.FORGE,Material.ANVIL,false,300,
            "铁匠的熟客 III","Smith’s Regular III","在正式对局中让铁匠完成自己的 300 笔升材或附魔订单。","Have the smith complete 300 equipment upgrades or enchantments for you in competitive matches."),
        new Entry("one_fell_swoop",Group.ENGINEERING,Material.PISTON,false,1,
            "一闸打尽","One Fell Swoop","在正式对局中亲自操作矿闸，在同一次落闸中压死至少 3 只怪潮怪物。","Operate a gate in a competitive match and crush at least 3 wave mobs in a single closure."),
        new Entry("tunnel_sweeper",Group.WAVE,Material.ROTTEN_FLESH,false,10,
            "矿井清道夫 I","Tunnel Sweeper I","在正式对局中累计消灭 10 只怪潮怪物，亲手击杀和自己控制的矿闸压杀均计入。","Defeat 10 wave mobs across competitive matches, personally or with a gate you operate."),
        new Entry("tunnel_sweeper_ii",Group.WAVE,Material.ROTTEN_FLESH,false,25,
            "矿井清道夫 II","Tunnel Sweeper II","在正式对局中累计消灭 25 只怪潮怪物，亲手击杀和自己控制的矿闸压杀均计入。","Defeat 25 wave mobs across competitive matches, personally or with a gate you operate."),
        new Entry("tunnel_sweeper_iii",Group.WAVE,Material.ROTTEN_FLESH,false,100,
            "矿井清道夫 III","Tunnel Sweeper III","在正式对局中累计消灭 100 只怪潮怪物，亲手击杀和自己控制的矿闸压杀均计入。","Defeat 100 wave mobs across competitive matches, personally or with a gate you operate."),
        new Entry("lost",Group.EXPLORE,Material.COMPASS,false,1,
            "路在哪？","I’m Lost!","在一局中连续 400 秒没有回到己方基地。","Stay away from your base for 400 consecutive seconds in one match."),
        new Entry("button_hunter",Group.EXPLORE,Material.POLISHED_BLACKSTONE_BUTTON,true,1,
            "按钮猎人","Button Hunter","在一局冰冻矿井中亲手按下四个不同的黑石按钮。","Press all four different blackstone buttons in one Frozen Mine match."),
        new Entry("hidden_passage",Group.EXPLORE,Material.COPPER_TRAPDOOR,true,1,
            "发现暗道","Secret Passage","在正式对局中穿过经典矿井内由铜活板门覆盖的上下通道。","Traverse a copper-trapdoor shaft in the Classic Mine during a competitive match."),
        new Entry("boss_stash",Group.SECRET,Material.NETHERITE_SCRAP,true,1,
            "我什么都没看见","I Saw Nothing","翻出老板的私房钱，趁他没来赶紧放回去。","Find the boss’s secret stash and put it back before he notices."),
        new Entry("down_to_the_wire",Group.SECRET,Material.CLOCK,true,1,
            "千钧一发","Down to the Wire","在限时正式对局最后 10 秒亲自交矿，使己方达到绿宝石目标并立即获胜。","In the final 10 seconds of a timed competitive match, bank the emeralds that win the match."),
        new Entry("precious_cargo",Group.SECRET,Material.TOTEM_OF_UNDYING,true,1,
            "差一点就交代了","Precious Cargo","在正式对局中携带至少 3 个绿宝石受伤至 2 颗心或以下，在同一条命内将其中至少 3 个存入己方仓库。","Survive a hit at 2 hearts or less while carrying at least 3 emeralds, then bank 3 of them in the same life."),
        new Entry("remote_control",Group.SECRET,Material.WIND_CHARGE,true,1,
            "隔空拉闸","Remote Control","在正式对局中从超过 8 格外发射风弹切换矿闸，并让这次落闸压死一名敌方玩家。","Switch a gate with a wind charge fired from over 8 blocks away and crush an enemy player in that closure."),
        new Entry("blessing_in_disguise",Group.SECRET,Material.TRIPWIRE_HOOK,true,1,
            "祸福相依","Blessing in Disguise？","在正式对局中控制矿闸，压死任意一名玩家，敌我均可。","Operate a gate in a competitive match and crush a player from either team."),
        new Entry("hired",Group.CAREER,Material.BOOK,false,1,
            "正式入职","You're Hired","完成第一场正式对局","Complete a competitive match"),
        new Entry("attendance",Group.CAREER,Material.PAPER,false,10,
            "全勤矿工 I","Perfect Attendance I","累计完成10场正式对局","Complete 10 competitive matches"),
        new Entry("attendance_ii",Group.CAREER,Material.PAPER,false,50,
            "全勤矿工 II","Perfect Attendance II","累计完成50场正式对局","Complete 50 competitive matches"),
        new Entry("attendance_iii",Group.CAREER,Material.PAPER,false,200,
            "全勤矿工 III","Perfect Attendance III","累计完成200场正式对局","Complete 200 competitive matches"),
        new Entry("all_access",Group.CAREER,Material.MAP,false,6,
            "六井通行证","All Access","在六张地图各赢一场","Win on all six maps"),
        new Entry("unstoppable",Group.CAREER,Material.GOLDEN_CARROT,false,5,
            "常胜将军","Unstoppable","连胜五场","Win five matches in a row"),
        new Entry("comeback",Group.CAREER,Material.SHIELD,false,1,
            "逆风翻盘","Against All Odds","落后10颗绿宝石后获胜","Win after trailing by 10 emeralds"),
        new Entry("hair",Group.CAREER,Material.CLOCK,false,1,
            "险胜","By a Hair","以一颗绿宝石的优势获胜","Win by exactly one emerald"),
        new Entry("shutout",Group.CAREER,Material.IRON_DOOR,false,1,
            "零封","Shutout","对手未交付绿宝石时获胜","Win without conceding an emerald"),
        new Entry("one_man",Group.CAREER,Material.EMERALD_BLOCK,false,1,
            "独当一面","One-Man Army","交付全队至少80%的绿宝石并获胜","Deliver at least 80% of your team's emeralds and win"),
        new Entry("first_blood",Group.COMBAT,Material.STONE_SWORD,false,1,
            "初露锋芒","First Blood","首次击杀敌方玩家","Kill an enemy player"),
        new Entry("slayer",Group.COMBAT,Material.DIAMOND_SWORD,false,25,
            "百人斩 I","Slayer I","累计击杀25名敌方玩家","Kill 25 enemy players"),
        new Entry("slayer_ii",Group.COMBAT,Material.DIAMOND_SWORD,false,100,
            "百人斩 II","Slayer II","累计击杀100名敌方玩家","Kill 100 enemy players"),
        new Entry("slayer_iii",Group.COMBAT,Material.DIAMOND_SWORD,false,500,
            "百人斩 III","Slayer III","累计击杀500名敌方玩家","Kill 500 enemy players"),
        new Entry("spree",Group.COMBAT,Material.IRON_AXE,false,1,
            "杀人不眨眼","Killing Spree","单次存活击杀5名敌方玩家","Kill five enemy players in one life"),
        new Entry("double_kill",Group.COMBAT,Material.SHEARS,false,1,
            "双杀","Double Kill","5秒内击杀两名敌方玩家","Kill two different enemies within 5 seconds"),
        new Entry("wipe",Group.COMBAT,Material.TNT,false,1,
            "团灭","Team Wipe","10秒内击杀全部对手，至少3人","Kill the entire enemy team of at least three within 10 seconds"),
        new Entry("sharpshooter",Group.COMBAT,Material.CROSSBOW,false,1,
            "百步穿杨","Sharpshooter","用弩击杀30格外的敌人","Kill an enemy from over 30 blocks away with a crossbow"),
        new Entry("above",Group.COMBAT,Material.HEAVY_CORE,false,1,
            "从天而降","Death From Above","从至少10格高处落下用重锤击杀敌人","Fall at least 10 blocks and kill an enemy with a mace"),
        new Entry("last_stand",Group.COMBAT,Material.TOTEM_OF_UNDYING,false,1,
            "最后一搏","Last Stand","生命值不超过2点时击杀敌人","Kill an enemy with at most two health points"),
        new Entry("robbery",Group.COMBAT,Material.EMERALD,false,1,
            "打劫！","Highway Robbery","击杀携带至少5颗绿宝石的敌人","Kill an enemy carrying at least five emeralds"),
        new Entry("flawless",Group.COMBAT,Material.DIAMOND_HELMET,false,1,
            "完美主义者","Flawless","单局至少击杀5名敌人且未死亡","Finish a match with five or more kills and no deaths"),
        new Entry("excavator",Group.MINING,Material.DIAMOND_PICKAXE,false,100,
            "挖掘机 I","Excavator I","累计开采100个矿点","Mine 100 ore nodes"),
        new Entry("excavator_ii",Group.MINING,Material.DIAMOND_PICKAXE,false,500,
            "挖掘机 II","Excavator II","累计开采500个矿点","Mine 500 ore nodes"),
        new Entry("excavator_iii",Group.MINING,Material.DIAMOND_PICKAXE,false,2000,
            "挖掘机 III","Excavator III","累计开采2000个矿点","Mine 2000 ore nodes"),
        new Entry("rush",Group.MINING,Material.DIAMOND,false,1,
            "钻石自由","Diamond Rush","单局亲自开采20颗钻石","Mine 20 diamonds in one match"),
        new Entry("loaded",Group.MINING,Material.ANVIL,false,1,
            "满载而归","Fully Loaded","四档负重时成功交矿","Deposit resources at burden level four"),
        new Entry("express",Group.MINING,Material.CLOCK,false,1,
            "闪电运输","Express Delivery","开采绿宝石后15秒内交付","Deliver a freshly mined emerald within 15 seconds"),
        new Entry("bulk",Group.MINING,Material.CHEST,false,1,
            "一趟顶十趟","Bulk Shipment","一次交付至少10颗绿宝石","Deliver at least 10 emeralds in one deposit"),
        new Entry("collector",Group.MINING,Material.BUNDLE,false,1,
            "什么都要","Collector","同时携带四种资源并交矿","Deposit all four resources together"),
        new Entry("safe_passage",Group.MINING,Material.SHIELD,false,1,
            "无伤运输","Safe Passage","单局交付至少15颗绿宝石，且全局未在携带绿宝石时阵亡","Deliver at least 15 emeralds in one match without ever dying while carrying emeralds"),
        new Entry("equipped",Group.FORGE,Material.DIAMOND_BOOTS,false,1,
            "全副武装","Fully Equipped","同时穿戴钻石头盔、护腿和靴子","Wear a diamond helmet, leggings and boots together"),
        new Entry("tools",Group.FORGE,Material.DIAMOND_PICKAXE,false,1,
            "工欲善其事","Tools of the Trade","制成兼有效率和时运的钻石镐","Forge a diamond pickaxe with Efficiency and Fortune"),
        new Entry("shopaholic",Group.FORGE,Material.CHEST,false,50,
            "购物狂 I","Shopaholic I","累计成功购买50次商品","Make 50 successful purchases"),
        new Entry("shopaholic_ii",Group.FORGE,Material.CHEST,false,250,
            "购物狂 II","Shopaholic II","累计成功购买250次商品","Make 250 successful purchases"),
        new Entry("shopaholic_iii",Group.FORGE,Material.CHEST,false,1000,
            "购物狂 III","Shopaholic III","累计成功购买1000次商品","Make 1000 successful purchases"),
        new Entry("buying_power",Group.FORGE,Material.NETHERITE_UPGRADE_SMITHING_TEMPLATE,false,1,
            "资本的力量","Buying Power","单局集齐全部七项队伍升级","Unlock all seven team upgrades in a match"),
        new Entry("spender",Group.FORGE,Material.DIAMOND_BLOCK,false,1,
            "大客户","Big Spender","单局在商店消费30颗钻石","Spend 30 diamonds at the shop in a match"),
        new Entry("rework",Group.FORGE,Material.DAMAGED_ANVIL,false,1,
            "返工","Back to the Anvil","把阵亡降级的装备恢复到原等级","Restore a death-downgraded item to its former tier"),
        new Entry("perfectionist",Group.FORGE,Material.ENCHANTED_BOOK,false,1,
            "精益求精","Perfectionist","将一件装备的保护升到IV","Upgrade a piece of armor to Protection IV"),
        new Entry("no_slacking",Group.FORGE,Material.BELL,false,1,
            "别摸鱼！","Back to Work!","单局完成至少一份自己的订单，且本队铁匠整局未摸鱼","Complete an order and keep your team's smith from slacking for the entire match"),
        new Entry("relay",Group.FORGE,Material.SPYGLASS,false,1,
            "接力赛","Relay Race","自己离开时有队友接替监工，且这份订单全程未摸鱼","Have a teammate supervise while you are away and finish that order without any slacking"),
        new Entry("gatekeeper",Group.ENGINEERING,Material.LEVER,false,50,
            "闸门管理员 I","Gatekeeper I","累计成功操作50次闸门","Operate a gate 50 times"),
        new Entry("gatekeeper_ii",Group.ENGINEERING,Material.LEVER,false,200,
            "闸门管理员 II","Gatekeeper II","累计成功操作200次闸门","Operate a gate 200 times"),
        new Entry("gatekeeper_iii",Group.ENGINEERING,Material.LEVER,false,1000,
            "闸门管理员 III","Gatekeeper III","累计成功操作1000次闸门","Operate a gate 1000 times"),
        new Entry("remote",Group.ENGINEERING,Material.WIND_CHARGE,false,10,
            "遥控技术","Remote Access","用风弹成功操作10次闸门","Operate gates with wind charges 10 times"),
        new Entry("brake",Group.ENGINEERING,Material.TRIPWIRE_HOOK,false,1,
            "紧急制动","Emergency Brake","落闸压死正在追击自己的怪物","Crush a monster chasing you with a gate"),
        new Entry("assist",Group.ENGINEERING,Material.IRON_BARS,false,1,
            "借刀杀人","Let Them Do It","开闸后10秒内，怪潮在该闸门中心8格内击杀敌人","Have a wave mob kill an enemy within 8 blocks of a gate you opened in the last 10 seconds"),
        new Entry("lockdown",Group.ENGINEERING,Material.IRON_DOOR,false,1,
            "坑道封锁","Lockdown","单局用闸门压死3名敌人","Crush three enemies with gates in one match"),
        new Entry("two_birds",Group.ENGINEERING,Material.PISTON,false,1,
            "一箭双雕","Two Birds","一次落闸同时压死玩家和怪物","Crush both a player and a monster with one shutter"),
        new Entry("railway",Group.ENGINEERING,Material.MINECART,false,1000,
            "铁路职工","Railway Worker","累计乘坐矿车1000格","Ride a minecart for 1000 blocks"),
        new Entry("husks",Group.WAVE,Material.ROTTEN_FLESH,false,1,
            "尸壳收割机","Husk Harvester","单局击杀30只尸壳","Kill 30 husks in a match"),
        new Entry("archers",Group.WAVE,Material.SKELETON_SKULL,false,1,
            "弓手终结者","Archer's Bane","单局击杀10只骷髅","Kill 10 skeletons in a match"),
        new Entry("sweep",Group.WAVE,Material.BRUSH,false,1,
            "清场","Clean Sweep","全队消灭完整一波怪潮","Eliminate an entire wave as a team"),
        new Entry("bring",Group.WAVE,Material.BELL,false,1,
            "越战越勇","Bring It On","单局主动提前放潮5次","Release five waves early in one match"),
        new Entry("hunter",Group.WAVE,Material.ZOMBIE_HEAD,false,1,
            "狩猎大师","Monster Hunter","单次存活击杀25只怪物","Kill 25 wave mobs in one life"),
        new Entry("defender",Group.WAVE,Material.SHIELD,false,50,
            "矿井守护者","Defender","在己方基地附近累计击杀50只怪物","Kill 50 wave mobs near your base"),
        new Entry("lucky",Group.WAVE,Material.DIAMOND,false,1,
            "富得流油","Lucky Loot","单局从怪物掉落中获得10颗钻石","Collect 10 diamonds from wave loot in one match"),
        new Entry("quiet",Group.EXPLORE,Material.SCULK_SENSOR,false,1,
            "别吵醒它","Let It Sleep","经典矿井 · 在音波前完成中央挖矿并离开","Classic Mine · Mine in the center and leave before a sonic boom"),
        new Entry("ringing",Group.EXPLORE,Material.GOAT_HORN,false,1,
            "耳鸣","Ringing Ears","经典矿井 · 单次存活承受3次监守者音波","Classic Mine · Survive three sonic booms in one life"),
        new Entry("dance",Group.EXPLORE,Material.SCULK_SHRIEKER,false,1,
            "与监守者共舞","Dance with the Warden","经典矿井 · 监守者满怒时击杀敌人","Classic Mine · Kill an enemy at maximum Warden rage"),
        new Entry("tiger",Group.EXPLORE,Material.DEEPSLATE_EMERALD_ORE,false,1,
            "虎口拔牙","In the Lion's Den","冰冻矿井 · 被矿卫追击时开采3个富矿","Frozen Mine · Mine three rich nodes while pursued by guards in a match"),
        new Entry("chase",Group.EXPLORE,Material.NETHERITE_HELMET,false,1,
            "你追我赶","Double Trouble","冰冻矿井 · 同时被两名矿卫追击","Frozen Mine · Have two guards target you at once"),
        new Entry("stealth",Group.EXPLORE,Material.LEATHER_BOOTS,false,1,
            "完美潜入","Perfect Infiltration","冰冻矿井 · 开采富矿后避开矿卫伤害并交矿","Frozen Mine · Deposit after mining rich ore without taking guard damage"),
        new Entry("flyer",Group.EXPLORE,Material.RED_MUSHROOM_BLOCK,false,1,
            "菌盖飞人","Cap Hopper","巨蕈深窟 · 连续踏上10个不同的上层菌盖","Visit ten different upper mushroom caps in a row"),
        new Entry("hazard",Group.EXPLORE,Material.POISONOUS_POTATO,false,1,
            "生物危害","Biohazard","巨蕈深窟 · 满额中毒后存活返回安全区","Return to safety alive after reaching full exposure"),
        new Entry("antidote",Group.EXPLORE,Material.GOLDEN_APPLE,false,1,
            "毒性耐受","Antidote","巨蕈深窟 · 用金苹果解除满额中毒威胁","Use a golden apple at full exposure"),
        new Entry("last_train",Group.EXPLORE,Material.POWERED_RAIL,false,1,
            "末班车","Last Train","巨蕈深窟 · 坐矿车跑完整条快线","Ride an entire express line in a minecart"),
        new Entry("intercept",Group.EXPLORE,Material.WARPED_FUNGUS,false,1,
            "高空拦截","Aerial Interception","巨蕈深窟 · 在上层蘑菇平台击杀敌人","Kill an enemy from an upper mushroom cap"),
        new Entry("spores",Group.EXPLORE,Material.FLOWERING_AZALEA,false,1,
            "孢子采集者","Spore Collector","巨蕈深窟 · 单局在污染富矿区采矿10次","Mine 10 nodes in polluted rich zones in one match"),
        new Entry("who",Group.SECRET,Material.SOUL_SAND,true,1,
            "我是谁？我在哪？","Where Am I?","单局连续死亡5次且期间没有玩家击杀","Die five times in a row without a player kill"),
        new Entry("own_goal",Group.SECRET,Material.IRON_TRAPDOOR,true,1,
            "自食其果","Own Goal","亲手操作闸门压死自己","Crush yourself with a gate"),
        new Entry("freeloader",Group.SECRET,Material.RABBIT_FOOT,true,1,
            "空手套白狼","Something for Nothing","单局未挖矿却交付至少5颗绿宝石","Finish with five emeralds delivered without mining"),
        new Entry("passing",Group.SECRET,Material.FEATHER,true,1,
            "我只是路过","Just Passing Through","未造成伤害并赢得比赛","Win a match without dealing damage"),
        new Entry("pick_only",Group.SECRET,Material.STONE_PICKAXE,true,1,
            "真正的矿工","A Real Miner","仅用镐近战并用镐击杀敌方玩家","Use only pickaxes in melee and kill an enemy with one"),
        new Entry("no_upgrade",Group.SECRET,Material.BARRIER,true,1,
            "拒绝消费","No Upgrades","全队未购买任何升级并获胜","Win without buying any team upgrades"),
        new Entry("miracle",Group.SECRET,Material.GLISTERING_MELON_SLICE,true,1,
            "医学奇迹","Medical Miracle","剩半颗心时用卷轴成功回城","Recall successfully with half a heart left"),
        new Entry("overtime",Group.SECRET,Material.CLOCK,true,1,
            "加班费呢？","Overtime","无限时间对局中持续游玩30分钟","Play for 30 uninterrupted minutes in an untimed match"),
        new Entry("mole",Group.SECRET,Material.REDSTONE_TORCH,true,1,
            "有内鬼","Inside Job","一次落闸同时压死自己和敌人","Crush yourself and an enemy in one gate drop"),
        new Entry("summit",Group.SECRET,Material.SCAFFOLDING,true,1,
            "这里也能上来？","How Did You Get Up Here?","与大厅最高处被困的矿工交谈","Talk to the stranded miner above the lobby")
    );
    private static final Map<String,Entry> BY_ID=new HashMap<>();
    static {
        for(Entry entry:ALL)if(BY_ID.put(entry.id,entry)!=null)throw new IllegalStateException(entry.id);
    }
    // dev_room (施工现场 / Under Construction) reserved until the builder supplies the room.
    static Entry find(String id){return BY_ID.get(id);}
    record Cell(int slot,Entry entry){}
    private static final Map<Group,List<Cell>> PAGES=new EnumMap<>(Group.class);
    static {
        arrange(Group.CAREER,
                "first_win apprentice intermediate_miner master_miner",
                "hired attendance attendance_ii attendance_iii",
                "all_access unstoppable one_man",
                "comeback hair shutout");
        arrange(Group.COMBAT,
                "battle_hardened battle_hardened_ii battle_hardened_iii",
                "slayer slayer_ii slayer_iii",
                "first_blood double_kill spree wipe massacre flawless",
                "sharpshooter watchout_above above last_stand robbery haunting_the_mine");
        arrange(Group.MINING,
                "excavator excavator_ii excavator_iii",
                "veteran_hauler veteran_hauler_ii veteran_hauler_iii",
                "rush crazy_miner collector loaded",
                "express special_delivery bulk safe_passage");
        arrange(Group.FORGE,
                "smiths_regular smiths_regular_ii smiths_regular_iii",
                "shopaholic shopaholic_ii shopaholic_iii",
                "equipped tools rework perfectionist",
                "no_slacking relay spender buying_power");
        arrange(Group.ENGINEERING,
                "gatekeeper gatekeeper_ii gatekeeper_iii",
                "remote brake assist railway",
                "lockdown two_birds one_fell_swoop");
        arrange(Group.WAVE,
                "tunnel_sweeper tunnel_sweeper_ii tunnel_sweeper_iii",
                "husks archers hunter defender",
                "bring sweep lucky");
        arrange(Group.EXPLORE,
                "hidden_passage quiet ringing dance",
                "button_hunter tiger chase stealth",
                "flyer hazard antidote last_train intercept spores",
                "lost");
        arrange(Group.SECRET,
                "boss_stash summit who miracle overtime",
                "down_to_the_wire precious_cargo freeloader passing no_upgrade",
                "remote_control blessing_in_disguise own_goal mole pick_only");
        if(PAGES.values().stream().mapToInt(List::size).sum()!=ALL.size())
            throw new IllegalStateException("Incomplete achievement pages");
    }
    private static void arrange(Group group,String... rows){
        List<Cell> cells=new ArrayList<>();
        Set<String> seen=new HashSet<>();
        int row=1;
        for(String line:rows){
            var ids=line.split(" ");
            int[] columns=switch(ids.length){
                case 1 -> new int[]{4};
                case 3 -> new int[]{2,4,6};
                case 4 -> new int[]{1,3,5,7};
                case 5 -> new int[]{2,3,4,5,6};
                case 6 -> new int[]{1,2,3,5,6,7};
                default -> throw new IllegalArgumentException(line);
            };
            for(int i=0;i<ids.length;i++){
                var a=find(ids[i]);
                if(a==null||a.group()!=group||!seen.add(ids[i])||row>4)
                    throw new IllegalArgumentException(line);
                cells.add(new Cell(9*row+columns[i],a));
            }
            row++;
        }
        PAGES.put(group,List.copyOf(cells));
    }
    static List<Cell> page(Group group){return PAGES.get(group);}
    static List<Entry> entries(Group group){return page(group).stream().map(Cell::entry).toList();}
    static String progress(int value,int goal){
        int fill=(int)Math.min(10,10L*value/Math.max(1,goal));
        return "▰".repeat(fill)+"▱".repeat(10-fill);
    }
}
