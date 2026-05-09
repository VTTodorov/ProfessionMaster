-- HAG_Data.lua
-- Profession route data for WotLK/Ascension 3.3.5 client.
-- Data is intentionally conservative: it favors reliable, broadly available routes.

PM_PROFESSION_DATA = {
    ["Alchemy"] = {
        type = "craft",
        icon = "Interface\\Icons\\Trade_Alchemy",
        description = "Craft potions and elixirs efficiently. Pair with Herbalism.",
        steps = {
            {min=1,max=60, craft="Minor Healing Potion", mats="Peacebloom x1, Silverleaf x1, Empty Vial x1", farm="Peacebloom, Silverleaf", zones="Elwynn Forest, Tirisfal Glades, Dun Morogh, Durotar, Mulgore", notes="Train Journeyman around 50."},
            {min=60,max=110, craft="Lesser Healing Potion", mats="Minor Healing Potion x1, Briarthorn x1", farm="Briarthorn, Mageroyal", zones="Westfall, Silverpine Forest, The Barrens, Loch Modan", notes="Use stored Minor Healing Potions."},
            {min=110,max=140, craft="Healing Potion", mats="Bruiseweed x1, Briarthorn x1, Leaded Vial x1", farm="Bruiseweed, Briarthorn", zones="Redridge Mountains, Stonetalon Mountains, Ashenvale, Duskwood", notes="Craft until yellow, then move on."},
            {min=140,max=185, craft="Greater Healing Potion", mats="Liferoot x1, Kingsblood x1, Leaded Vial x1", farm="Liferoot, Kingsblood", zones="Arathi Highlands, Stranglethorn Vale, Wetlands, Swamp of Sorrows", notes="Great value range for self-farmed herbs."},
            {min=185,max=210, craft="Elixir of Agility", mats="Stranglekelp x1, Goldthorn x1, Leaded Vial x1", farm="Goldthorn, Stranglekelp", zones="Arathi Highlands, Badlands, STV coast, Tanaris coast", notes="Coastal Stranglekelp pairs well with Goldthorn circuits."},
            {min=210,max=250, craft="Superior Healing Potion", mats="Sungrass x1, Khadgar's Whisker x1, Crystal Vial x1", farm="Sungrass, Khadgar's Whisker", zones="Feralas, The Hinterlands, Azshara, Searing Gorge", notes="Train Artisan before pushing past 225."},
            {min=250,max=285, craft="Major Healing Potion", mats="Golden Sansam x2, Mountain Silversage x1, Crystal Vial x1", farm="Golden Sansam, Mountain Silversage", zones="Felwood, Western Plaguelands, Eastern Plaguelands, Un'Goro Crater", notes="Felwood is usually the most compact route."},
            {min=285,max=300, craft="Major Mana Potion", mats="Dreamfoil x3, Icecap x2, Crystal Vial x1", farm="Dreamfoil, Icecap", zones="Winterspring, Eastern Plaguelands, Silithus", notes="Winterspring is best if you also need Icecap."},
            {min=300,max=315, craft="Volatile Healing Potion", mats="Golden Sansam x1, Felweed x1, Imbued Vial x1", farm="Felweed, Golden Sansam", zones="Hellfire Peninsula, Zangarmarsh", notes="Only if your Ascension realm enables Outland profession caps."},
            {min=315,max=350, craft="Elixir of Healing Power", mats="Golden Sansam x1, Dreaming Glory x1, Imbued Vial x1", farm="Dreaming Glory, Felweed", zones="Hellfire Peninsula, Terokkar Forest, Nagrand", notes="Good general Outland route."},
            {min=350,max=375, craft="Resurgent Healing Potion", mats="Goldclover x2, Imbued Vial x1", farm="Goldclover", zones="Howling Fjord, Borean Tundra", notes="Only if Northrend profession caps are enabled."},
            {min=375,max=450, craft="Potion of Nightmares / Flask routes", mats="Goldclover, Tiger Lily, Talandra's Rose, Frost Lotus", farm="Northrend herbs", zones="Sholazar Basin, Zul'Drak, Storm Peaks, Icecrown", notes="Choose the cheapest yellow/orange recipe available on your realm."},
        },
        shopping = {"Empty Vial", "Leaded Vial", "Crystal Vial", "Imbued Vial", "Peacebloom", "Silverleaf", "Briarthorn", "Bruiseweed", "Kingsblood", "Liferoot", "Goldthorn", "Sungrass", "Khadgar's Whisker", "Golden Sansam", "Dreamfoil", "Icecap"}
    },
    ["Herbalism"] = {
        type = "gather",
        icon = "Interface\\Icons\\Spell_Nature_NatureTouchGrow",
        description = "Farm herbs by skill bracket. Pair with Alchemy or Inscription.",
        steps = {
            {min=1,max=70, craft="Gather starter herbs", mats="Peacebloom, Silverleaf, Earthroot", farm="Peacebloom, Silverleaf, Earthroot", zones="Elwynn Forest, Tirisfal Glades, Dun Morogh, Durotar, Mulgore", notes="Circle the outer edge of starter zones."},
            {min=70,max=115, craft="Gather mid-low herbs", mats="Mageroyal, Briarthorn, Stranglekelp", farm="Mageroyal, Briarthorn, Stranglekelp", zones="Westfall, Silverpine Forest, The Barrens, Darkshore", notes="Follow roads, rivers, and coastlines."},
            {min=115,max=170, craft="Gather Bruiseweed/Kingsblood", mats="Bruiseweed, Wild Steelbloom, Kingsblood", farm="Bruiseweed, Kingsblood", zones="Redridge, Stonetalon, Ashenvale, Duskwood, Wetlands", notes="Mountain edges are excellent for Steelbloom."},
            {min=170,max=230, craft="Gather Goldthorn/Liferoot", mats="Liferoot, Fadeleaf, Goldthorn, Khadgar's Whisker", farm="Goldthorn, Liferoot", zones="Arathi Highlands, STV, Swamp of Sorrows, Badlands", notes="Arathi loops are efficient and safe."},
            {min=230,max=285, craft="Gather Sungrass/Blindweed", mats="Sungrass, Blindweed, Ghost Mushroom, Gromsblood", farm="Sungrass, Khadgar's Whisker, Blindweed", zones="Feralas, Hinterlands, Azshara, Swamp of Sorrows", notes="Swamp of Sorrows is strong for Blindweed."},
            {min=285,max=300, craft="Gather endgame classic herbs", mats="Dreamfoil, Plaguebloom, Mountain Silversage, Icecap", farm="Dreamfoil, Plaguebloom, Icecap", zones="Winterspring, Eastern Plaguelands, Felwood, Silithus", notes="Winterspring for Icecap; EPL for Plaguebloom."},
            {min=300,max=375, craft="Gather Outland herbs", mats="Felweed, Dreaming Glory, Terocone, Ancient Lichen, Netherbloom", farm="Felweed, Dreaming Glory, Terocone", zones="Hellfire, Zangarmarsh, Terokkar, Nagrand, Netherstorm", notes="Follow zone edges and water lines."},
            {min=375,max=450, craft="Gather Northrend herbs", mats="Goldclover, Tiger Lily, Talandra's Rose, Adder's Tongue, Icethorn, Lichbloom", farm="Goldclover, Tiger Lily, Adder's Tongue", zones="Borean Tundra, Howling Fjord, Sholazar Basin, Storm Peaks, Icecrown", notes="Sholazar is the king of dense herb loops."},
        },
        shopping = {}
    },
    ["Mining"] = {
        type = "gather",
        icon = "Interface\\Icons\\Trade_Mining",
        description = "Mine ore by bracket. Pair with Blacksmithing, Engineering, or Jewelcrafting.",
        steps = {
            {min=1,max=65, craft="Copper routes", mats="Copper Ore, Rough Stone", farm="Copper Ore", zones="Durotar, Dun Morogh, Elwynn, Tirisfal, Mulgore", notes="Circle mountains and cave entrances."},
            {min=65,max=125, craft="Tin/Silver routes", mats="Tin Ore, Silver Ore, Coarse Stone", farm="Tin Ore", zones="The Barrens, Loch Modan, Westfall, Redridge, Silverpine", notes="Mine copper until Tin is reliable."},
            {min=125,max=175, craft="Iron/Gold routes", mats="Iron Ore, Gold Ore, Heavy Stone", farm="Iron Ore", zones="Arathi Highlands, Thousand Needles, Alterac Mountains, Desolace", notes="Arathi outer loop is excellent."},
            {min=175,max=245, craft="Mithril routes", mats="Mithril Ore, Truesilver Ore, Solid Stone", farm="Mithril Ore", zones="Badlands, Tanaris, Hinterlands, Searing Gorge", notes="Badlands has dense ridges."},
            {min=245,max=300, craft="Thorium routes", mats="Thorium Ore, Dense Stone", farm="Thorium Ore", zones="Un'Goro, Winterspring, EPL, Silithus, Burning Steppes", notes="Rich Thorium starts becoming valuable late."},
            {min=300,max=375, craft="Fel Iron/Adamantite routes", mats="Fel Iron Ore, Adamantite Ore", farm="Fel Iron, Adamantite", zones="Hellfire, Zangarmarsh, Nagrand, Shadowmoon", notes="Hellfire perimeter for Fel Iron."},
            {min=375,max=450, craft="Cobalt/Saronite routes", mats="Cobalt Ore, Saronite Ore", farm="Cobalt, Saronite", zones="Borean Tundra, Howling Fjord, Sholazar, Icecrown", notes="Sholazar and Icecrown are strong late."},
        },
        shopping = {}
    },
    ["Blacksmithing"] = {
        type = "craft",
        icon = "Interface\\Icons\\Trade_BlackSmithing",
        description = "Convert bars into efficient skill-ups. Pair with Mining.",
        steps = {
            {min=1,max=75, craft="Rough Sharpening Stone / Rough Grinding Stone", mats="Rough Stone", farm="Copper Ore, Rough Stone", zones="Starter mining zones", notes="Use stone before bars when possible."},
            {min=75,max=125, craft="Coarse Grinding Stone / Runed Copper Belt", mats="Coarse Stone, Copper Bar", farm="Tin/Copper", zones="Barrens, Loch Modan, Westfall", notes="Save grinding stones for later recipes."},
            {min=125,max=185, craft="Golden Rod / Green Iron Bracers", mats="Iron Bar, Gold Bar, Heavy Stone", farm="Iron Ore", zones="Arathi, Thousand Needles", notes="Rods often sell to enchanters."},
            {min=185,max=225, craft="Heavy Mithril Gauntlet / Mithril Spurs if available", mats="Mithril Bar, Solid Stone", farm="Mithril Ore", zones="Badlands, Tanaris", notes="Use trainer/vendor recipes you have."},
            {min=225,max=300, craft="Thorium Belt / Imperial Plate pieces", mats="Thorium Bar", farm="Thorium Ore", zones="Un'Goro, Winterspring, EPL", notes="Thorium is the main bottleneck."},
            {min=300,max=375, craft="Fel Iron Plate/Barsmithing routes", mats="Fel Iron Bar, Adamantite Bar", farm="Fel Iron, Adamantite", zones="Outland mining zones", notes="Pick cheapest orange recipes."},
            {min=375,max=450, craft="Cobalt items then Saronite items", mats="Cobalt Bar, Saronite Bar", farm="Cobalt, Saronite", zones="Northrend mining zones", notes="Northrend trainer recipes carry this well."},
        },
        shopping = {"Rough Stone", "Coarse Stone", "Heavy Stone", "Solid Stone", "Dense Stone", "Copper Bar", "Bronze Bar", "Iron Bar", "Mithril Bar", "Thorium Bar", "Fel Iron Bar", "Cobalt Bar", "Saronite Bar"}
    },
    ["Engineering"] = {
        type = "craft",
        icon = "Interface\\Icons\\Trade_Engineering",
        description = "Level with powders, parts, and explosives. Pair with Mining.",
        steps = {
            {min=1,max=75, craft="Rough Blasting Powder / Handful of Copper Bolts", mats="Rough Stone, Copper Bar", farm="Copper Ore", zones="Starter mining zones", notes="Save bolts for later."},
            {min=75,max=150, craft="Coarse Blasting Powder / Bronze Tube", mats="Coarse Stone, Bronze Bar", farm="Tin/Copper", zones="Barrens, Loch Modan, Westfall", notes="Keep powders and tubes."},
            {min=150,max=200, craft="Heavy Blasting Powder / Gyrochronatom", mats="Heavy Stone, Iron Bar, Gold Power Core", farm="Iron Ore", zones="Arathi, Thousand Needles", notes="Stock up on stone."},
            {min=200,max=260, craft="Solid Blasting Powder / Mithril Casing", mats="Solid Stone, Mithril Bar", farm="Mithril Ore", zones="Badlands, Tanaris", notes="Mithril is the bottleneck."},
            {min=260,max=300, craft="Thorium Widget / Dense Blasting Powder", mats="Thorium Bar, Dense Stone", farm="Thorium Ore", zones="Un'Goro, Winterspring, EPL", notes="Use dense stone heavily."},
            {min=300,max=375, craft="Fel Iron Casing / Adamantite Frame", mats="Fel Iron Bar, Adamantite Bar", farm="Outland ore", zones="Hellfire, Nagrand, Netherstorm", notes="Trainer recipes are efficient."},
            {min=375,max=450, craft="Handful of Cobalt Bolts / Saronite Bombs", mats="Cobalt Bar, Saronite Bar", farm="Northrend ore", zones="Borean, Howling Fjord, Sholazar", notes="Keep all intermediate parts."},
        },
        shopping = {"Rough Stone", "Coarse Stone", "Heavy Stone", "Solid Stone", "Dense Stone", "Copper Bar", "Bronze Bar", "Iron Bar", "Mithril Bar", "Thorium Bar", "Fel Iron Bar", "Cobalt Bar", "Saronite Bar"}
    },
    ["Enchanting"] = {
        type = "craft",
        icon = "Interface\\Icons\\Trade_Engraving",
        description = "Level using dusts, essences, rods, and cheap enchants.",
        steps = {
            {min=1,max=75, craft="Enchant Bracer - Minor Health / Minor Deflection", mats="Strange Dust, Lesser Magic Essence", farm="Disenchant low-level greens", zones="Any starter dungeon/questing area", notes="Buy/make Runed Copper Rod first."},
            {min=75,max=150, craft="Enchant Bracer - Minor Stamina / Enchant Shield - Minor Stamina", mats="Strange Dust, Soul Dust", farm="Deadmines, Wailing Caverns, low greens", zones="Low-level dungeons", notes="Use cheapest yellow recipe."},
            {min=150,max=225, craft="Enchant Bracer - Strength / Enchant Boots - Lesser Stamina", mats="Soul Dust, Vision Dust", farm="SM, Razorfen, quest greens", zones="Scarlet Monastery, RFK/RFD", notes="Trainer recipes carry most of this."},
            {min=225,max=300, craft="Enchant Bracer - Greater Strength / Enchant Chest - Major Health", mats="Vision Dust, Dream Dust, Illusion Dust", farm="BRD, Stratholme, Scholo greens", zones="Classic high-level dungeons", notes="Rods are required at thresholds."},
            {min=300,max=375, craft="Outland bracer/glove enchants", mats="Arcane Dust, Planar Essence", farm="Outland greens", zones="Hellfire, Zangarmarsh, Outland dungeons", notes="Disenchant everything cheap."},
            {min=375,max=450, craft="Northrend bracer/cloak enchants", mats="Infinite Dust, Cosmic Essence", farm="Northrend greens", zones="Northrend questing/dungeons", notes="Use vellums if available on your realm."},
        },
        shopping = {"Copper Rod", "Silver Rod", "Golden Rod", "Truesilver Rod", "Arcanite Rod", "Fel Iron Rod", "Adamantite Rod", "Eternium Rod", "Titanium Rod", "Strange Dust", "Soul Dust", "Vision Dust", "Dream Dust", "Illusion Dust", "Arcane Dust", "Infinite Dust"}
    },
    ["Tailoring"] = {
        type = "craft",
        icon = "Interface\\Icons\\Trade_Tailoring",
        description = "Level with cloth bolts and inexpensive cloth gear.",
        steps = {
            {min=1,max=75, craft="Bolt of Linen Cloth / Brown Linen pieces", mats="Linen Cloth", farm="Humanoids level 5-20", zones="Westfall, Silverpine, Barrens", notes="Make bolts first."},
            {min=75,max=125, craft="Bolt of Woolen Cloth / Gray Woolen Shirt", mats="Wool Cloth", farm="Humanoids level 16-30", zones="Stockades, SFK, Hillsbrad", notes="Wool can be expensive."},
            {min=125,max=175, craft="Bolt of Silk Cloth / Azure Silk items", mats="Silk Cloth", farm="Humanoids level 28-40", zones="SM, STV, Dustwallow", notes="Scarlet Monastery is excellent."},
            {min=175,max=250, craft="Bolt of Mageweave / Black Mageweave pieces", mats="Mageweave Cloth", farm="Humanoids level 40-50", zones="Tanaris pirates, Feralas, Hinterlands", notes="Black Mageweave is reliable."},
            {min=250,max=300, craft="Bolt of Runecloth / Runecloth Belt/Bag", mats="Runecloth", farm="Humanoids level 50-60", zones="WPL, EPL, BRD, Silithus", notes="Runecloth Bags are useful."},
            {min=300,max=375, craft="Bolt of Netherweave / Netherweave Bags", mats="Netherweave Cloth", farm="Outland humanoids", zones="Hellfire, Shadowmoon, Netherstorm", notes="Bags often recover cost."},
            {min=375,max=450, craft="Bolt of Frostweave / Frostweave Bags", mats="Frostweave Cloth", farm="Northrend humanoids", zones="Icecrown, Storm Peaks, dungeons", notes="Save Infinite Dust if enchanting alt."},
        },
        shopping = {"Linen Cloth", "Wool Cloth", "Silk Cloth", "Mageweave Cloth", "Runecloth", "Netherweave Cloth", "Frostweave Cloth"}
    },
    ["Leatherworking"] = {
        type = "craft",
        icon = "Interface\\Icons\\Trade_LeatherWorking",
        description = "Level with armor kits and leather pieces. Pair with Skinning.",
        steps = {
            {min=1,max=75, craft="Light Armor Kit / Embossed Leather Gloves", mats="Light Leather", farm="Light Leather", zones="Starter beast zones", notes="Convert scraps first."},
            {min=75,max=150, craft="Fine Leather Belt / Dark Leather Boots", mats="Medium Leather, Fine Thread", farm="Medium Leather", zones="Barrens, Hillsbrad, Wetlands", notes="Save cured hides if needed."},
            {min=150,max=200, craft="Heavy Armor Kit / Guardian Pants", mats="Heavy Leather", farm="Heavy Leather", zones="STV, Desolace, Dustwallow", notes="Armor kits are simple."},
            {min=200,max=250, craft="Nightscape Headband / Thick Armor Kit", mats="Thick Leather", farm="Thick Leather", zones="Feralas, Hinterlands, Tanaris", notes="Nightscape route is reliable."},
            {min=250,max=300, craft="Wicked Leather Headband / Rugged Armor Kit", mats="Rugged Leather", farm="Rugged Leather", zones="Un'Goro, Winterspring, EPL", notes="Rugged Leather is main bottleneck."},
            {min=300,max=375, craft="Knothide Armor Kits / Fel Leather pieces", mats="Knothide Leather", farm="Outland beasts", zones="Nagrand, Hellfire, Blade's Edge", notes="Nagrand beast loops are strong."},
            {min=375,max=450, craft="Borean Armor Kit / Arctic pieces", mats="Borean Leather", farm="Northrend beasts", zones="Borean Tundra, Sholazar, Storm Peaks", notes="Turn scraps into leather first."},
        },
        shopping = {"Light Leather", "Medium Leather", "Heavy Leather", "Thick Leather", "Rugged Leather", "Knothide Leather", "Borean Leather"}
    },
    ["Skinning"] = {
        type = "gather",
        icon = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
        description = "Skin beasts by level bracket. Pair with Leatherworking.",
        steps = {
            {min=1,max=75, craft="Skin starter beasts", mats="Light Leather", farm="Boars, wolves, cats", zones="Durotar, Elwynn, Tirisfal, Mulgore, Dun Morogh", notes="Skin everything while questing."},
            {min=75,max=150, craft="Skin medium beasts", mats="Medium Leather", farm="Bears, cats, raptors", zones="Barrens, Hillsbrad, Wetlands, Darkshore", notes="Beast-dense quest hubs are best."},
            {min=150,max=225, craft="Skin heavy/thick beasts", mats="Heavy Leather, Thick Leather", farm="Raptors, turtles, cats", zones="STV, Dustwallow, Desolace, Badlands", notes="STV is very efficient."},
            {min=225,max=300, craft="Skin rugged beasts", mats="Rugged Leather", farm="Devilsaurs, bears, cats", zones="Un'Goro, Winterspring, EPL", notes="Un'Goro is dense and profitable."},
            {min=300,max=375, craft="Skin Outland beasts", mats="Knothide Leather", farm="Clefthoof, ravagers, warp stalkers", zones="Nagrand, Hellfire, Blade's Edge", notes="Nagrand clefthoof loops are excellent."},
            {min=375,max=450, craft="Skin Northrend beasts", mats="Borean Leather", farm="Rhinos, mammoths, cats", zones="Borean Tundra, Sholazar Basin, Storm Peaks", notes="Sholazar is ideal."},
        },
        shopping = {}
    },
    ["Jewelcrafting"] = {
        type = "craft",
        icon = "Interface\\Icons\\INV_Misc_Gem_01",
        description = "Prospect ore and craft stone/gem jewelry. Pair with Mining.",
        steps = {
            {min=1,max=75, craft="Delicate Copper Wire / Tigerseye Band", mats="Copper Bar, Tigerseye, Malachite", farm="Copper Ore", zones="Starter mining zones", notes="Prospect or buy cheap low gems."},
            {min=75,max=150, craft="Bronze Settings / Ring of Silver Might", mats="Bronze Bar, Silver Bar, low gems", farm="Tin/Silver Ore", zones="Barrens, Loch Modan", notes="Save settings."},
            {min=150,max=225, craft="Mithril Filigree / Engraved Truesilver Ring", mats="Mithril Bar, Truesilver Bar", farm="Mithril Ore", zones="Badlands, Tanaris", notes="Mithril-heavy bracket."},
            {min=225,max=300, craft="Thorium Setting / Emerald Lion Ring", mats="Thorium Bar, Azerothian gems", farm="Thorium Ore", zones="Un'Goro, EPL, Winterspring", notes="Prospecting helps smooth costs."},
            {min=300,max=375, craft="Outland gem cuts / Fel Iron Blood Ring", mats="Outland gems, Fel Iron/Adamantite", farm="Fel Iron, Adamantite", zones="Hellfire, Nagrand, Netherstorm", notes="Cut orange/yellow gems you have."},
            {min=375,max=450, craft="Northrend gem cuts / rings", mats="Northrend gems, Titanium/Eternal elements", farm="Cobalt, Saronite, Titanium", zones="Sholazar, Icecrown, Storm Peaks", notes="Daily recipes may affect best path."},
        },
        shopping = {"Copper Bar", "Bronze Bar", "Mithril Bar", "Thorium Bar", "Fel Iron Bar", "Adamantite Bar", "Cobalt Bar", "Saronite Bar", "Tigerseye", "Malachite", "Shadowgem", "Moss Agate"}
    },
    ["Inscription"] = {
        type = "craft",
        icon = "Interface\\Icons\\INV_Inscription_Tradeskill01",
        description = "Mill herbs into pigments and craft inks/glyphs. Pair with Herbalism.",
        steps = {
            {min=1,max=75, craft="Ivory Ink / Moonglow Ink / low glyphs", mats="Peacebloom, Silverleaf, Earthroot", farm="Starter herbs", zones="Starter zones", notes="Mill cheap herbs in stacks of 5."},
            {min=75,max=150, craft="Midnight Ink / glyphs", mats="Mageroyal, Briarthorn, Bruiseweed", farm="Low-mid herbs", zones="Barrens, Westfall, Silverpine, Redridge", notes="Craft orange glyphs where possible."},
            {min=150,max=225, craft="Jadefire Ink / Celestial Ink / glyphs", mats="Kingsblood, Liferoot, Goldthorn", farm="Mid herbs", zones="Arathi, STV, Swamp of Sorrows", notes="Herb prices determine route."},
            {min=225,max=300, craft="Shimmering Ink / Ink of the Sky", mats="Sungrass, Blindweed, Dreamfoil", farm="High classic herbs", zones="Feralas, Felwood, EPL", notes="Dreamfoil is useful later too."},
            {min=300,max=375, craft="Ethereal Ink / Outland glyphs", mats="Felweed, Dreaming Glory, Terocone", farm="Outland herbs", zones="Hellfire, Terokkar, Nagrand", notes="Use cheapest Outland herbs."},
            {min=375,max=450, craft="Ink of the Sea / Northrend glyphs", mats="Goldclover, Tiger Lily, Adder's Tongue", farm="Northrend herbs", zones="Borean, Howling Fjord, Sholazar", notes="Sholazar herb density is excellent."},
        },
        shopping = {"Light Parchment", "Common Parchment", "Peacebloom", "Silverleaf", "Briarthorn", "Kingsblood", "Sungrass", "Dreamfoil", "Felweed", "Goldclover"}
    },
    ["Cooking"] = {
        type = "secondary",
        icon = "Interface\\Icons\\INV_Misc_Food_15",
        description = "Secondary profession food route.",
        steps = {
            {min=1,max=75, craft="Spice Bread / charred meats", mats="Simple Flour, Mild Spices, low meats", farm="Vendor mats / starter beasts", zones="Major cities, starter zones", notes="Vendor recipe first."},
            {min=75,max=150, craft="Boiled Clams / Crab Cake / Curiously Tasty Omelet", mats="Clam Meat, Crawler Meat, Raptor Egg", farm="Coasts and raptors", zones="Westfall, Darkshore, Barrens, Hillsbrad", notes="Use whatever is abundant."},
            {min=150,max=225, craft="Roast Raptor / Jungle Stew", mats="Raptor Flesh, Tiger Meat", farm="Raptors/cats", zones="STV, Arathi, Dustwallow", notes="STV carries this well."},
            {min=225,max=300, craft="Monster Omelet / Tender Wolf Steak", mats="Giant Egg, Tender Wolf Meat", farm="Owls, wolves", zones="Felwood, Winterspring, Hinterlands", notes="Buy the Artisan book if required."},
            {min=300,max=375, craft="Ravager Dog / Talbuk Steak", mats="Ravager Flesh, Talbuk Venison", farm="Outland beasts", zones="Hellfire, Nagrand", notes="Nagrand food is efficient."},
            {min=375,max=450, craft="Northern Stew / WotLK feasts", mats="Chilled Meat, fish/meats", farm="Northrend beasts/fishing", zones="Borean, Howling Fjord, Sholazar", notes="Daily cooking tokens may matter."},
        },
        shopping = {"Simple Flour", "Mild Spices", "Hot Spices", "Soothing Spices", "Chilled Meat"}
    },
    ["First Aid"] = {
        type = "secondary",
        icon = "Interface\\Icons\\Spell_Holy_SealOfSacrifice",
        description = "Secondary profession bandage route.",
        steps = {
            {min=1,max=80, craft="Linen Bandage / Heavy Linen Bandage", mats="Linen Cloth", farm="Low humanoids", zones="Starter humanoid camps", notes="Heavy bandages when available."},
            {min=80,max=150, craft="Wool Bandage / Heavy Wool Bandage", mats="Wool Cloth", farm="Low-mid humanoids", zones="SFK, Stockades, Hillsbrad", notes="Train Expert when needed."},
            {min=150,max=210, craft="Silk Bandage / Heavy Silk Bandage", mats="Silk Cloth", farm="Scarlet humanoids", zones="Scarlet Monastery, STV", notes="SM is great for cloth."},
            {min=210,max=260, craft="Mageweave Bandage / Heavy Mageweave Bandage", mats="Mageweave Cloth", farm="40-50 humanoids", zones="Tanaris, Feralas, Hinterlands", notes="Use Heavy when it turns orange."},
            {min=260,max=300, craft="Runecloth Bandage / Heavy Runecloth Bandage", mats="Runecloth", farm="50-60 humanoids", zones="WPL, EPL, BRD", notes="Classic cap route."},
            {min=300,max=375, craft="Netherweave Bandage / Heavy Netherweave Bandage", mats="Netherweave Cloth", farm="Outland humanoids", zones="Hellfire, Netherstorm", notes="Straightforward."},
            {min=375,max=450, craft="Frostweave Bandage / Heavy Frostweave Bandage", mats="Frostweave Cloth", farm="Northrend humanoids", zones="Icecrown, Storm Peaks, dungeons", notes="Straightforward."},
        },
        shopping = {"Linen Cloth", "Wool Cloth", "Silk Cloth", "Mageweave Cloth", "Runecloth", "Netherweave Cloth", "Frostweave Cloth"}
    },
    ["Fishing"] = {
        type = "secondary",
        icon = "Interface\\Icons\\Trade_Fishing",
        description = "Fish by zone bracket.",
        steps = {
            {min=1,max=75, craft="Fish starter waters", mats="Raw Brilliant Smallfish, Longjaw Mud Snapper", farm="Starter fish", zones="Starter zones and capital city water", notes="Use a lure if fish escape."},
            {min=75,max=150, craft="Fish low-mid waters", mats="Bristle Whisker Catfish, Oily Blackmouth", farm="Low-mid fish", zones="Barrens, Westfall, Silverpine, Darkshore", notes="Coasts help with alchemy fish oils."},
            {min=150,max=225, craft="Fish mid waters", mats="Mithril Head Trout, Firefin Snapper", farm="Mid fish", zones="STV, Arathi, Dustwallow, Desolace", notes="STV has many schools."},
            {min=225,max=300, craft="Fish high classic waters", mats="Raw Whitescale Salmon, Stonescale Eel", farm="High fish", zones="Feralas, Tanaris, Azshara, Eastern Plaguelands", notes="Night fishing can matter for eels."},
            {min=300,max=375, craft="Fish Outland waters", mats="Feltail, Golden Darter, Spotted Feltail", farm="Outland fish", zones="Zangarmarsh, Terokkar, Nagrand", notes="Zangarmarsh is very convenient."},
            {min=375,max=450, craft="Fish Northrend waters", mats="Nettlefish, Glacial Salmon, Musselback Sculpin", farm="Northrend fish", zones="Borean, Howling Fjord, Sholazar, Dragonblight", notes="Pools are fastest."},
        },
        shopping = {"Fishing Pole", "Shiny Bauble", "Nightcrawlers", "Aquadynamic Fish Attractor"}
    }
}

PM_PROFESSION_ALIASES = {
    ["Alchemy"]="Alchemy",
    ["Herbalism"]="Herbalism",
    ["Mining"]="Mining",
    ["Blacksmithing"]="Blacksmithing",
    ["Engineering"]="Engineering",
    ["Enchanting"]="Enchanting",
    ["Tailoring"]="Tailoring",
    ["Leatherworking"]="Leatherworking",
    ["Skinning"]="Skinning",
    ["Jewelcrafting"]="Jewelcrafting",
    ["Inscription"]="Inscription",
    ["Cooking"]="Cooking",
    ["First Aid"]="First Aid",
    ["Fishing"]="Fishing",
}
