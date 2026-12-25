--level世界 -- task分支 -- room地块/彩蛋等

GLOBAL.setmetatable(env, {
    __index = function(t, k)
        return GLOBAL.rawget(GLOBAL, k)
    end,
})

local AddLevelPreInitAny = AddLevelPreInitAny
local AddTaskPreInit = AddTaskPreInit

local Rooms = {
    ["Sacred"] = {
        enable = GetModConfigData("TheLargestSacred"),
    },
}

for taskname, data in pairs(Rooms) do
    if data.enable then
        AddTaskPreInit(taskname, function(task)
            if type(task.room_choices) ~= "table" then
                return
            end

            local original_random = math.random
            local max_counts = {}

            local success, err = pcall(function()
                math.random = function(min, max)
                    if min == nil then
                        return original_random()
                    elseif max == nil then
                        return min
                    end

                    return max
                end

                for room, count in pairs(task.room_choices) do
                    if type(count) == "function" then
                        max_counts[room] = count()
                    end
                end

                for room, count in pairs(max_counts) do
                    local max_count = count
                    task.room_choices[room] = function()
                        return max_count
                    end
                end
            end)

            math.random = original_random

            if not success then
                error(err)
            end
        end)
    end
end

local tasks = {
    forest = {
        {id = "Badlands", describe = "Badlands/恶地群系", type = "required", force = false},
        {id = "Beeeees!", describe = "Beeeees!/蜂王平原群系", type = "required", force = false},
        {id = "Dig that rock", describe = "Dig that rock/混合地群系", type = "required", force = false},
        {id = "For a nice walk", describe = "For a nice walk/曼德拉草森林群系", type = "required", force = false},
        {id = "Forest hunters", describe = "Forest hunters/海象森林群系", type = "required", force = false},
        {id = "Great Plains", describe = "Great Plains/大草原群系", type = "required", force = false},
        {id = "Lightning Bluff", describe = "Lightning Bluff/绿洲沙漠群系", type = "required", force = false},
        {id = "Make a pick", describe = "Make a pick/出生地群系", type = "required", force = false},
        {id = "MoonIsland_Baths", describe = "Moon Island Baths/月岛浴场群系", type = "required", force = false},
        {id = "MoonIsland_Beach", describe = "Moon Island Beach/月岛海滩群系", type = "required", force = false},
        {id = "MoonIsland_Forest", describe = "Moon Island Forest/月岛森林群系", type = "required", force = false},
        {id = "MoonIsland_IslandShards", describe = "Moon Island Island Shards/月岛碎片群系", type = "required", force = false},
        {id = "MoonIsland_Mine", describe = "Moon Island Mine/月岛矿区群系", type = "required", force = false},
        {id = "Speak to the king", describe = "Speak to the king/猪王树林群系", type = "required", force = false},
        {id = "Squeltch", describe = "Squeltch/大沼泽群系", type = "required", force = false},

        {id = "Befriend the pigs", describe = "Pig Village/猪村森林群系", type = "optional", force = GetModConfigData("BefriendThePigs")},
        {id = "Frogs and bugs", describe = "Frogs and bugs/蜜蜂池塘区群系", type = "optional", force = GetModConfigData("FrogsAndBugs")},
        {id = "Kill the spiders", describe = "Spider Quarry/蜘蛛矿区群系", type = "optional", force = GetModConfigData("KillTheSpiders")},
        {id = "Killer bees!", describe = "Killer Bees/杀人蜂平原群系", type = "optional", force = GetModConfigData("KillerBee")},
        {id = "Magic meadow", describe = "Frog Ponds/森林池塘区群系", type = "optional", force = GetModConfigData("MagicMeadow")},
        {id = "Make a Beehat", describe = "Secondary Meteor Area/繁花陨石区群系", type = "optional", force = GetModConfigData("SecondaryMeteor")},
        {id = "Mole Colony Deciduous", describe = "Secondary Deciduous/鼹鼠桦树林群系", type = "optional", force = GetModConfigData("SecondaryDeciduous")},
        {id = "Mole Colony Rocks", describe = "Rocky/大矿区群系", type = "optional", force = GetModConfigData("MoleColonyRocks")},
        {id = "MooseBreedingTask", describe = "Moose Breeding Task/麋鹿鹅繁殖地群系", type = "optional", force = GetModConfigData("MooseBreedingTask")},
        {id = "The hunters", describe = "Triple MacTusk/海象平原群系", type = "optional", force = GetModConfigData("MacTusk")},
    },

    cave = {
        {id = "ArchiveMaze", describe = "Archive Maze/远古档案馆群系", type = "required", force = false},
        {id = "AtriumMaze", describe = "Atrium Maze/中庭群系", type = "required", force = false},
        {id = "BigBatCave", describe = "Big Bat Cave/大蝙蝠洞群系", type = "required", force = false},
        {id = "BlueForest", describe = "Blue Forest/蓝蘑菇森林群系", type = "required", force = false},
        {id = "CaveExitTask1", describe = "Cave Exit Task 1/洞穴入口一群系", type = "required", force = false},
        {id = "CaveExitTask10", describe = "Cave Exit Task 10/洞穴入口十群系", type = "required", force = false},
        {id = "CaveExitTask2", describe = "Cave Exit Task 2/洞穴入口二群系", type = "required", force = false},
        {id = "CaveExitTask3", describe = "Cave Exit Task 3/洞穴入口三群系", type = "required", force = false},
        {id = "CaveExitTask4", describe = "Cave Exit Task 4/洞穴入口四群系", type = "required", force = false},
        {id = "CaveExitTask5", describe = "Cave Exit Task 5/洞穴入口五群系", type = "required", force = false},
        {id = "CaveExitTask6", describe = "Cave Exit Task 6/洞穴入口六群系", type = "required", force = false},
        {id = "CaveExitTask7", describe = "Cave Exit Task 7/洞穴入口七群系", type = "required", force = false},
        {id = "CaveExitTask8", describe = "Cave Exit Task 8/洞穴入口八群系", type = "required", force = false},
        {id = "CaveExitTask9", describe = "Cave Exit Task 9/洞穴入口九群系", type = "required", force = false},
        {id = "CentipedeCaveTask", describe = "Centipede Cave Task/喷气孔群系", type = "required", force = false},
        {id = "GreenForest", describe = "Green Forest/绿蘑菇森林群系", type = "required", force = false},
        {id = "LichenLand", describe = "Lichen Land/苔藓地群系", type = "required", force = false},
        {id = "Military", describe = "Military/军事区群系", type = "required", force = false},
        {id = "MoonCaveForest", describe = "Moon Cave Forest/月亮洞窟群系", type = "required", force = false},
        {id = "MudCave", describe = "Mud Cave/泥泞洞穴群系", type = "required", force = false},
        {id = "MudLights", describe = "Mud Lights/泥泞光照区群系", type = "required", force = false},
        {id = "MudPit", describe = "Mud Pit/泥坑区群系", type = "required", force = false},
        {id = "MudWorld", describe = "Mud World/泥泞世界群系", type = "required", force = false},
        {id = "RedForest", describe = "Red Forest/红蘑菇森林群系", type = "required", force = false},
        {id = "Residential", describe = "Residential/住宅区群系", type = "required", force = false},
        {id = "RockyLand", describe = "Rocky Land/石虾地群系", type = "required", force = false},
        {id = "Sacred", describe = "Sacred/圣地群系", type = "required", force = false},
        {id = "SacredAltar", describe = "Sacred Altar/圣地祭坛群系", type = "required", force = false},
        {id = "SpillagmiteCaverns", describe = "Spillagmite Caverns/蛛网岩洞穴群系", type = "required", force = false},
        {id = "TheLabyrinth", describe = "The Labyrinth/迷宫群系", type = "required", force = false},
        {id = "ToadStoolTask1", describe = "Toad Stool Task 1/蟾蜍洞穴一群系", type = "required", force = false},
        {id = "ToadStoolTask2", describe = "Toad Stool Task 2/蟾蜍洞穴二群系", type = "required", force = false},
        {id = "ToadStoolTask3", describe = "Toad Stool Task 3/蟾蜍洞穴三群系", type = "required", force = false},

        {id = "BatCloister", describe = "Bat Cloister/蝙蝠居处群系", type = "optional", force = false},
        {id = "CaveJungle", describe = "Cave Jungle/洞穴丛林群系", type = "optional", force = false},
        {id = "CaveSwamp", describe = "Cave Swamp/洞穴沼泽群系", type = "optional", force = false},
        {id = "FungalNoiseForest", describe = "Fungal Noise Forest/混合蘑菇森林群系", type = "optional", force = false},
        {id = "FungalNoiseMeadow", describe = "Fungal Noise Meadow/混合蘑菇草地群系", type = "optional", force = false},
        {id = "MilitaryPits", describe = "Military Pits/军事小道群系", type = "optional", force = GetModConfigData("MilitaryPits")},
        {id = "MoreAltars", describe = "More Altars/额外祭坛区群系", type = "optional", force = GetModConfigData("MoreAltars")},
        {id = "MuddySacred", describe = "Muddy Sacred/泥泞圣地群系", type = "optional", force = GetModConfigData("MuddySacred")},
        {id = "PleasantSinkhole", describe = "Pleasant Sinkhole/舒适落水洞群系", type = "optional", force = false},
        {id = "RabbitCity", describe = "Rabbit City/兔人城群系", type = "optional", force = false},
        {id = "RabbitSpiderWar", describe = "Rabbit Spider War/蛛兔战场群系", type = "optional", force = false},
        {id = "RabbitTown", describe = "Rabbit Town/兔人镇群系", type = "optional", force = false},
        {id = "Residential2", describe = "Residential 2/住宅区二群系", type = "optional", force = false},
        {id = "Residential3", describe = "Residential 3/住宅区三群系", type = "optional", force = false},
        {id = "SacredDanger", describe = "Sacred Danger/高危圣地群系", type = "optional", force = GetModConfigData("SacredDanger")},
        {id = "SpiderLand", describe = "Spider Land/蜘蛛地群系", type = "optional", force = false},
        {id = "SwampySinkhole", describe = "Swampy Sinkhole/沼泽化落水洞群系", type = "optional", force = false},
        {id = "UndergroundForest", describe = "Underground Forest/地下森林群系", type = "optional", force = false},
    },
}

local function RemoveTask(task_list, task_id)
    local removed = false
    for index = #task_list, 1, -1 do
        if task_list[index] == task_id then
            table.remove(task_list, index)
            removed = true
        end
    end
    return removed
end

local function ContainsTask(task_list, task_id)
    for _, task in ipairs(task_list) do
        if task == task_id then
            return true
        end
    end
    return false
end

local function ProcessLevel(level)
    local level_tasks = tasks[level.location]
    if level_tasks == nil then
        return
    end

    local _tasks = level.tasks or {}
    local _optionaltasks = level.optionaltasks or {}
    local total_task_count = #_tasks + (level.numoptionaltasks or 0)

    for _, task in ipairs(level_tasks) do
        if task.force == 0 then
            RemoveTask(_tasks, task.id)
            RemoveTask(_optionaltasks, task.id)
        elseif task.force == 2 then
            RemoveTask(_tasks, task.id)
            if not ContainsTask(_optionaltasks, task.id) then
                table.insert(_optionaltasks, task.id)
            end
        end
    end

    for _, task in ipairs(level_tasks) do
        if task.force == 1 then
            RemoveTask(_optionaltasks, task.id)
            if not ContainsTask(_tasks, task.id) and #_tasks < total_task_count then
                table.insert(_tasks, task.id)
            end
        end
    end

    level.numoptionaltasks = math.max(0, math.min(total_task_count - #_tasks, #_optionaltasks))
end

local function PrintLevelTasks(level)
    local _tasks = level.tasks or {}
    local _optionaltasks = level.optionaltasks or {}

    print("[Better Biomes] level: " .. tostring(level.location))
    print("[Better Biomes] tasks (" .. #_tasks .. "): " .. table.concat(_tasks, ", "))
    print("[Better Biomes] optionaltasks (" .. #_optionaltasks .. "): " .. table.concat(_optionaltasks, ", "))
    print("[Better Biomes] numoptionaltasks: " .. tostring(level.numoptionaltasks or 0))
end

AddLevelPreInitAny(function(level)
    ProcessLevel(level)
    PrintLevelTasks(level)
end)

