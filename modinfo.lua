local lang = locale
local function translate(String)  -- use this fn can be automatically translated according to the language in the table
	String.zhr = String.zh
	String.zht = String.zht or String.zh
	return String[lang] or String.en
end

--The name of the mod displayed in the 'mods' screen.
name = translate({en = "Better Biomes", zh = "更好的地形(地图)"})

--A description of the mod.
description = translate({
	en = [[Server-only mod. Clients do not need to install or enable it.

You can configure whether the following biomes generate:

Forest biomes:
- Triple MacTusk
- Killer Bee
- Secondary Deciduous
- Secondary Meteor Area
- Pig Village
- Frogs and bugs
- Spider Quarry
- Frog Ponds
- Rocky
- Moose Breeding Task

Cave biomes:
- More Altars
- Sacred Danger
- Military Pits
- Muddy Sacred

Choose whether the Sacred biome always generates the maximum number of rooms.

Choose whether to replace twiggy trees with saplings at the start of the world.]],
	zh = [[仅服务器端生效，客户端无需安装或启用。

你可以配置是否生成以下地形：

森林地形：
- 三海象平原
- 杀人蜂平原
- 第二桦树林
- 第二陨石区
- 猪村森林
- 蜜蜂池塘区
- 蜘蛛矿区
- 森林池塘区
- 大矿区
- 麋鹿鹅繁殖地

洞穴地形：
- 额外祭坛区
- 高危圣地
- 军事矿坑
- 泥泞圣地

选择是否让“圣地”地形总是生成最多的房间。

选择是否在开局时将多枝树替换为树苗。]]
})


--Who wrote this awesome mod?
author = "好想好想吃兔兔"

--A version number so you can ask people if they are running an old version of your mod.
version = "1.0.7"

--This lets other players know if your mod is out of date. This typically needs to be updated every time there's a new game update.
api_version = 10

if not folder_name:find("workshop-") then
    name = name .. " - Dev"
    version = version .. "-dev"
    priority = priority - 1
end

dst_compatible = true

--This lets clients know if they need to get the mod from the Steam Workshop to join the game
all_clients_require_mod = false

--This determines whether it causes a server to be marked as modded (and shows in the mod list)
client_only_mod = false

--This lets people search for servers with this mod by these tags
server_filter_tags = {"map", "biome"}


priority =-20  --模组优先级0-10 mod 加载的顺序   0最后载入  覆盖大值

configuration_options={ --模组变量配置

	{name = "Title",label = translate({en = "FOREST", zh = "森林"}),options = {{description = "", data = ""},}, default = "",},

	{
		name = "MacTusk",--modmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Triple MacTusk", zh = "3海象平原"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 1
	},

	{
		name = "KillerBee",--modmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Killer Bees", zh = "杀人蜂平原"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 1
	},

	{
		name = "SecondaryDeciduous",--modmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Secondary Deciduous", zh = "第二桦树林"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 0
	},

	{
		name = "SecondaryMeteor",--modmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Secondary Meteor Area", zh = "第二陨石区"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 0
	},

	{
		name = "BefriendThePigs",--modworldgenmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Pig Village", zh = "猪村森林"}),--游戏里显示的名字
		options ={
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},

	{
		name = "FrogsAndBugs",--modworldgenmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Frogs and bugs", zh = "蜜蜂池塘区"}),--游戏里显示的名字
		options ={
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},

	{
		name = "KillTheSpiders",--modworldgenmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Spider Quarry", zh = "蜘蛛矿区"}),--游戏里显示的名字
		options ={
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},

	{
		name = "MagicMeadow",--modworldgenmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Frog Ponds", zh = "森林池塘区"}),--游戏里显示的名字
		options ={
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},

	{
		name = "MoleColonyRocks",--modworldgenmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Rocky", zh = "大矿区"}),--游戏里显示的名字
		options ={
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},

	{
		name = "MooseBreedingTask",--modworldgenmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Moose Breeding Task", zh = "麋鹿鹅繁殖地"}),--游戏里显示的名字
		options ={
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},

	{name = "Title",label = translate({en = "RUINS", zh = "遗迹"}),options = {{description = "", data = ""},}, default = "",},

	{
		name = "TheLargestSacred",--modmain脚本里调用变量
		hover = translate({en = "This makes Sacred always generate the largest number of rooms", zh = "使得圣地总是生成最多的房间数量"}),
		label = translate({en = "The Largest Sacred", zh = "最大的圣地"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Enable", zh = "开启"}), data = true},
					{description = translate({en = "Disable(Default)",  zh = "关闭(默认)"}), data = false},
				},
		default = true
	},

	{
		name = "MoreAltars",--modmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "More Altars", zh = "额外祭坛区"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},

	{
		name = "SacredDanger",--modmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Sacred Danger", zh = "高危圣地"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},

	{
		name = "MilitaryPits",--modmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Military Pits", zh = "军事矿坑"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},
	
	{
		name = "MuddySacred",--modmain脚本里调用变量
		hover = translate({en = "Control whether this biome spawns during map generation", zh = "选择是否生成这个群落"}),
		label = translate({en = "Muddy Sacred", zh = "泥泞圣地"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Always", zh = "总是"}), data = 1},
					{description = translate({en = "Never",  zh = "从不"}), data = 0},
					{description = translate({en = "Random(Default)", zh = "随机(默认)"}), data = 2},
				},
		default = 2
	},

	{name = "Title",label = translate({en = "Others", zh = "其他"}),options = {{description = "", data = ""},}, default = "",},

	{
		name = "RemoveTwiggyTree",--modmain脚本里调用变量
		hover = translate({en = "No longer generate twiggy tree worlds", zh = "不再生成多枝树世界"}),
		label = translate({en = "Remove Twiggy Tree", zh = "移除多枝树"}),--游戏里显示的名字
		options ={	
					{description = translate({en = "Enable", zh = "启用"}), data = true},
					{description = translate({en = "Disable(Default)",  zh = "禁用(默认)"}), data = false},
				},
		default = false
	},
}

mod_dependencies = {
}

icon_atlas = "preview.xml"
icon = "preview.tex"
