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
    {id = "Badlands", location = "forest", describe = "Badlands/恶地群系", type = "required", force = false},
    {id = "Beeeees!", location = "forest", describe = "Beeeees!/蜂王平原群系", type = "required", force = false},
    {id = "Dig that rock", location = "forest", describe = "Dig that rock/混合地群系", type = "required", force = false},
    {id = "For a nice walk", location = "forest", describe = "For a nice walk/曼德拉草森林群系", type = "required", force = false},
    {id = "Forest hunters", location = "forest", describe = "Forest hunters/海象森林群系", type = "required", force = false},
    {id = "Great Plains", location = "forest", describe = "Great Plains/大草原群系", type = "required", force = false},
    {id = "Lightning Bluff", location = "forest", describe = "Lightning Bluff/绿洲沙漠群系", type = "required", force = false},
    {id = "Make a pick", location = "forest", describe = "Make a pick/出生地群系", type = "required", force = false},
    {id = "MoonIsland_Baths", location = "forest", describe = "Moon Island Baths/月岛浴场群系", type = "required", force = false},
    {id = "MoonIsland_Beach", location = "forest", describe = "Moon Island Beach/月岛海滩群系", type = "required", force = false},
    {id = "MoonIsland_Forest", location = "forest", describe = "Moon Island Forest/月岛森林群系", type = "required", force = false},
    {id = "MoonIsland_IslandShards", location = "forest", describe = "Moon Island Island Shards/月岛碎片群系", type = "required", force = false},
    {id = "MoonIsland_Mine", location = "forest", describe = "Moon Island Mine/月岛矿区群系", type = "required", force = false},
    {id = "Speak to the king", location = "forest", describe = "Speak to the king/猪王树林群系", type = "required", force = false},
    {id = "Squeltch", location = "forest", describe = "Squeltch/大沼泽群系", type = "required", force = false},

    {id = "Befriend the pigs", location = "forest", describe = "Pig Village/猪村森林群系", type = "optional", force = GetModConfigData("BefriendThePigs")},
    {id = "Frogs and bugs", location = "forest", describe = "Frogs and bugs/蜜蜂池塘区群系", type = "optional", force = GetModConfigData("FrogsAndBugs")},
    {id = "Kill the spiders", location = "forest", describe = "Spider Quarry/蜘蛛矿区群系", type = "optional", force = GetModConfigData("KillTheSpiders")},
    {id = "Killer bees!", location = "forest", describe = "Killer Bees/杀人蜂平原群系", type = "optional", force = GetModConfigData("KillerBee")},
    {id = "Magic meadow", location = "forest", describe = "Frog Ponds/森林池塘区群系", type = "optional", force = GetModConfigData("MagicMeadow")},
    {id = "Make a Beehat", location = "forest", describe = "Secondary Meteor Area/繁花陨石区群系", type = "optional", force = GetModConfigData("SecondaryMeteor")},
    {id = "Mole Colony Deciduous", location = "forest", describe = "Secondary Deciduous/鼹鼠桦树林群系", type = "optional", force = GetModConfigData("SecondaryDeciduous")},
    {id = "Mole Colony Rocks", location = "forest", describe = "Rocky/大矿区群系", type = "optional", force = GetModConfigData("MoleColonyRocks")},
    {id = "MooseBreedingTask", location = "forest", describe = "Moose Breeding Task/麋鹿鹅繁殖地群系", type = "optional", force = GetModConfigData("MooseBreedingTask")},
    {id = "The hunters", location = "forest", describe = "Triple MacTusk/海象平原群系", type = "optional", force = GetModConfigData("MacTusk")},

    {id = "ArchiveMaze", location = "cave", describe = "Archive Maze/远古档案馆群系", type = "required", force = false},
    {id = "AtriumMaze", location = "cave", describe = "Atrium Maze/中庭群系", type = "required", force = false},
    {id = "BigBatCave", location = "cave", describe = "Big Bat Cave/大蝙蝠洞群系", type = "required", force = false},
    {id = "BlueForest", location = "cave", describe = "Blue Forest/蓝蘑菇森林群系", type = "required", force = false},
    {id = "CaveExitTask1", location = "cave", describe = "Cave Exit Task 1/洞穴入口一群系", type = "required", force = false},
    {id = "CaveExitTask10", location = "cave", describe = "Cave Exit Task 10/洞穴入口十群系", type = "required", force = false},
    {id = "CaveExitTask2", location = "cave", describe = "Cave Exit Task 2/洞穴入口二群系", type = "required", force = false},
    {id = "CaveExitTask3", location = "cave", describe = "Cave Exit Task 3/洞穴入口三群系", type = "required", force = false},
    {id = "CaveExitTask4", location = "cave", describe = "Cave Exit Task 4/洞穴入口四群系", type = "required", force = false},
    {id = "CaveExitTask5", location = "cave", describe = "Cave Exit Task 5/洞穴入口五群系", type = "required", force = false},
    {id = "CaveExitTask6", location = "cave", describe = "Cave Exit Task 6/洞穴入口六群系", type = "required", force = false},
    {id = "CaveExitTask7", location = "cave", describe = "Cave Exit Task 7/洞穴入口七群系", type = "required", force = false},
    {id = "CaveExitTask8", location = "cave", describe = "Cave Exit Task 8/洞穴入口八群系", type = "required", force = false},
    {id = "CaveExitTask9", location = "cave", describe = "Cave Exit Task 9/洞穴入口九群系", type = "required", force = false},
    {id = "CentipedeCaveTask", location = "cave", describe = "Centipede Cave Task/喷气孔群系", type = "required", force = false},
    {id = "GreenForest", location = "cave", describe = "Green Forest/绿蘑菇森林群系", type = "required", force = false},
    {id = "LichenLand", location = "cave", describe = "Lichen Land/苔藓地群系", type = "required", force = false},
    {id = "Military", location = "cave", describe = "Military/军事区群系", type = "required", force = false},
    {id = "MoonCaveForest", location = "cave", describe = "Moon Cave Forest/月亮洞窟群系", type = "required", force = false},
    {id = "MudCave", location = "cave", describe = "Mud Cave/泥泞洞穴群系", type = "required", force = false},
    {id = "MudLights", location = "cave", describe = "Mud Lights/泥泞光照区群系", type = "required", force = false},
    {id = "MudPit", location = "cave", describe = "Mud Pit/泥坑区群系", type = "required", force = false},
    {id = "MudWorld", location = "cave", describe = "Mud World/泥泞世界群系", type = "required", force = false},
    {id = "RedForest", location = "cave", describe = "Red Forest/红蘑菇森林群系", type = "required", force = false},
    {id = "Residential", location = "cave", describe = "Residential/住宅区群系", type = "required", force = false},
    {id = "RockyLand", location = "cave", describe = "Rocky Land/石虾地群系", type = "required", force = false},
    {id = "Sacred", location = "cave", describe = "Sacred/圣地群系", type = "required", force = false},
    {id = "SacredAltar", location = "cave", describe = "Sacred Altar/圣地祭坛群系", type = "required", force = false},
    {id = "SpillagmiteCaverns", location = "cave", describe = "Spillagmite Caverns/蛛网岩洞穴群系", type = "required", force = false},
    {id = "TheLabyrinth", location = "cave", describe = "The Labyrinth/迷宫群系", type = "required", force = false},
    {id = "ToadStoolTask1", location = "cave", describe = "Toad Stool Task 1/蟾蜍洞穴一群系", type = "required", force = false},
    {id = "ToadStoolTask2", location = "cave", describe = "Toad Stool Task 2/蟾蜍洞穴二群系", type = "required", force = false},
    {id = "ToadStoolTask3", location = "cave", describe = "Toad Stool Task 3/蟾蜍洞穴三群系", type = "required", force = false},

    {id = "BatCloister", location = "cave", describe = "Bat Cloister/蝙蝠居处群系", type = "optional", force = false},
    {id = "CaveJungle", location = "cave", describe = "Cave Jungle/洞穴丛林群系", type = "optional", force = false},
    {id = "CaveSwamp", location = "cave", describe = "Cave Swamp/洞穴沼泽群系", type = "optional", force = false},
    {id = "FungalNoiseForest", location = "cave", describe = "Fungal Noise Forest/混合蘑菇森林群系", type = "optional", force = false},
    {id = "FungalNoiseMeadow", location = "cave", describe = "Fungal Noise Meadow/混合蘑菇草地群系", type = "optional", force = false},
    {id = "MilitaryPits", location = "cave", describe = "Military Pits/军事小道群系", type = "optional", force = GetModConfigData("MilitaryPits")},
    {id = "MoreAltars", location = "cave", describe = "More Altars/额外祭坛区群系", type = "optional", force = GetModConfigData("MoreAltars")},
    {id = "MuddySacred", location = "cave", describe = "Muddy Sacred/泥泞圣地群系", type = "optional", force = GetModConfigData("MuddySacred")},
    {id = "PleasantSinkhole", location = "cave", describe = "Pleasant Sinkhole/舒适落水洞群系", type = "optional", force = false},
    {id = "RabbitCity", location = "cave", describe = "Rabbit City/兔人城群系", type = "optional", force = false},
    {id = "RabbitSpiderWar", location = "cave", describe = "Rabbit Spider War/蛛兔战场群系", type = "optional", force = false},
    {id = "RabbitTown", location = "cave", describe = "Rabbit Town/兔人镇群系", type = "optional", force = false},
    {id = "Residential2", location = "cave", describe = "Residential 2/住宅区二群系", type = "optional", force = false},
    {id = "Residential3", location = "cave", describe = "Residential 3/住宅区三群系", type = "optional", force = false},
    {id = "SacredDanger", location = "cave", describe = "Sacred Danger/高危圣地群系", type = "optional", force = GetModConfigData("SacredDanger")},
    {id = "SpiderLand", location = "cave", describe = "Spider Land/蜘蛛地群系", type = "optional", force = false},
    {id = "SwampySinkhole", location = "cave", describe = "Swampy Sinkhole/沼泽化落水洞群系", type = "optional", force = false},
    {id = "UndergroundForest", location = "cave", describe = "Underground Forest/地下森林群系", type = "optional", force = false},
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
    local total_task_count = #level.tasks + level.numoptionaltasks

    for _, task in ipairs(tasks) do
        if task.location == level.location then
            if task.force == 0 then
                RemoveTask(level.tasks, task.id)
                RemoveTask(level.optionaltasks, task.id)
            elseif task.force == 2 then
                RemoveTask(level.tasks, task.id)
                if not ContainsTask(level.optionaltasks, task.id) then
                    table.insert(level.optionaltasks, task.id)
                end
            end
        end
    end

    for _, task in ipairs(tasks) do
        if task.location == level.location and task.force == 1 then
            RemoveTask(level.optionaltasks, task.id)
            if not ContainsTask(level.tasks, task.id) and #level.tasks < total_task_count then
                table.insert(level.tasks, task.id)
            end
        end
    end

    level.numoptionaltasks = math.max(0, math.min(total_task_count - #level.tasks, #level.optionaltasks))
end

local function PrintLevelTasks(level)
    print("[Better Biomes] level: " .. tostring(level.location))
    print("[Better Biomes] tasks (" .. #level.tasks .. "): " .. table.concat(level.tasks, ", "))
    print("[Better Biomes] optionaltasks (" .. #level.optionaltasks .. "): " .. table.concat(level.optionaltasks, ", "))
    print("[Better Biomes] numoptionaltasks: " .. tostring(level.numoptionaltasks))
end

AddLevelPreInitAny(function(level)
    ProcessLevel(level)
    PrintLevelTasks(level)
end)

