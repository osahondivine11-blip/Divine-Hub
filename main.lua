-- [[ 👑 99 NIGHTS IN THE FOREST: DEFINITIVE MASTER OVERLORD ]]
-- [[ COMPATIBLE WITH ALL EXECUTORS: DELTA, WAVE, BUNNI, XENO ]]

local OrionLib = loadstring(game:HttpGet(('https://githubusercontent.com')))()
local Window = OrionLib:MakeWindow({
    Name = "👑 99 Nights | MASTER OVERLORD", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "Overlord99Master",
    IntroText = "Initializing Overlord Hub..."
})

-- [[ GLOBAL SETTINGS ]]
_G.BaseLocation = nil
_G.KillRange = 30
_G.ChopRange = 30
_G.BringSearch = ""

-- [[ TAB 1: AURAS (COMBAT & HARVEST) ]]
local AuraTab = Window:MakeTab({Name = "Auras & Combat", Icon = "rbxassetid://4483345906"})

AuraTab:AddToggle({
    Name = "Universal Kill Aura (Bunnies, Wolves, Deer, Mobs)",
    Default = false,
    Callback = function(Value)
        _G.KillAura = Value
        while _G.KillAura do
            pcall(function()
                for _, v in pairs(game.Workspace:GetDescendants()) do
                    if v:FindFirstChild("Humanoid") and v.Name ~= game.Players.LocalPlayer.Name then
                        local r = v:FindFirstChild("HumanoidRootPart") or v:FindFirstChild("BasePart")
                        if r and (r.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= _G.KillRange then
                            game:GetService("ReplicatedStorage").Remotes.Attack:FireServer(v)
                        end
                    end
                end
            end)
            task.wait(0.1)
        end
    end    
})

AuraTab:AddSlider({
    Name = "Kill Aura Range", 
    Min = 5, Max = 200, Default = 30, 
    Color = Color3.fromRGB(255,0,0), 
    Increment = 1, 
    Callback = function(V) _G.KillRange = V end
})

AuraTab:AddToggle({
    Name = "Chop Aura (Auto-Break Trees)",
    Default = false,
    Callback = function(Value)
        _G.ChopAura = Value
        while _G.ChopAura do
            pcall(function()
                for _, v in pairs(game.Workspace:GetDescendants()) do
                    if (v.Name:lower():find("tree") or v.Name:lower():find("wood")) and v:IsA("BasePart") then
                        if (v.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= _G.ChopRange then
                            game:GetService("ReplicatedStorage").Remotes.Attack:FireServer(v)
                        end
                    end
                end
            end)
            task.wait(0.2)
        end
    end    
})

AuraTab:AddSlider({
    Name = "Chop Aura Range", 
    Min = 5, Max = 200, Default = 30, 
    Color = Color3.fromRGB(0,255,0), 
    Increment = 1, 
    Callback = function(V) _G.ChopRange = V end
})

-- [[ TAB 2: ITEM MAGNET & SEARCH ]]
local LootTab = Window:MakeTab({Name = "Item Magnet", Icon = "rbxassetid://4483362458"})

LootTab:AddButton({
    Name = "Set Campfire (Drop Point)", 
    Callback = function() 
        _G.BaseLocation = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame 
        OrionLib:MakeNotification({Name = "Base Set", Content = "Loot will fly to your current spot.", Time = 3})
    end
})

LootTab:AddTextbox({
    Name = "Search Items (Guns, Armor, Food, Fuel)", 
    Default = "", 
    TextDisappear = false, 
    Callback = function(V) _G.BringSearch = V:lower() end
})

LootTab:AddToggle({
    Name = "Bring Searched Items to Base",
    Default = false,
    Callback = function(Value)
        _G.Magnet = Value
        while _G.Magnet do
            pcall(function()
                for _, item in pairs(game.Workspace.Items:GetChildren()) do
                    if item.Name:lower():find(_G.BringSearch) then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = item.CFrame
                        task.wait(0.3)
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = _G.BaseLocation
                        task.wait(0.3)
                    end
                end
            end)
            task.wait(1)
        end
    end    
})

-- [[ TAB 3: MISSIONS & AUTO-RESCUE ]]
local MissionTab = Window:MakeTab({Name = "Missions", Icon = "rbxassetid://4483364237"})

MissionTab:AddToggle({
    Name = "Auto-Rescue Kids & Collect Diamonds",
    Default = false,
    Callback = function(Value)
        _G.Mission = Value
        while _G.Mission do
            pcall(function()
                for _, v in pairs(game.Workspace:GetDescendants()) do
                    if (v.Name:lower():find("kid") or v.Name:lower():find("diamond") or v.Name:lower():find("chest") or v.Name:lower():find("egg")) and v:IsA("BasePart") then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame
                        task.wait(0.5)
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = _G.BaseLocation
                    end
                end
            end)
            task.wait(2)
        end
    end    
})

-- [[ TAB 4: SURVIVAL AUTOMATION ]]
local SurvTab = Window:MakeTab({Name = "Survival", Icon = "rbxassetid://4483345906"})

SurvTab:AddToggle({
    Name = "Auto-Fuel Fire (Universal Fuel)",
    Default = false,
    Callback = function(Value)
        _G.AutoFuel = Value
        while _G.AutoFuel do
            pcall(function()
                for _, v in pairs(game.Workspace:GetDescendants()) do
                    if v.Name == "Campfire" or v.Name == "Fire" then
                        game:GetService("ReplicatedStorage").Remotes.AddFuel:FireServer(v)
                    end
                end
            end)
            task.wait(3)
        end
    end    
})

SurvTab:AddToggle({
    Name = "Auto-Eat (Prevent Starvation)",
    Default = false,
    Callback = function(Value)
        _G.AutoEat = Value
        while _G.AutoEat do
            if game.Players.LocalPlayer.Character.Stats.Hunger.Value < 40 then
                for _, tool in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                    if tool.Name:lower():find("meat") or tool.Name:lower():find("berry") then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                        tool:Activate()
                    end
                end
            end
            task.wait(5)
        end
    end    
})

-- [[ TAB 5: VISUALS & SETTINGS ]]
local UtilTab = Window:MakeTab({Name = "Visuals & Utility", Icon = "rbxassetid://4483345906"})

UtilTab:AddButton({
    Name = "Night Skip (FullBright / No Fog)",
    Callback = function()
        game:GetService("Lighting").Brightness = 2
        game:GetService("Lighting").ClockTime = 14
        game:GetService("Lighting").FogEnd = 100000
    end    
})

UtilTab:AddToggle({
    Name = "Universal ESP (Gems/Eggs/Chests)",
    Default = false,
    Callback = function(Value)
        _G.ESP = Value
        while _G.ESP do
            for _, v in pairs(game.Workspace:GetDescendants()) do
                if (v.Name:lower():find("egg") or v.Name:lower():find("chest") or v.Name:lower():find("diamond")) and not v:FindFirstChild("Highlight") then
                    Instance.new("Highlight", v).FillColor = Color3.fromRGB(255,255,0)
                end
            end
            task.wait(5)
        end
    end    
})

-- [[ ANTI-BAN PROTECTION ]]
local mt = getrawmetatable(game)
setreadonly(mt, false)
local old = mt.__namecall
mt.__namecall = newcclosure(function(self, ...)
    if getnamecallmethod() == "FireServer" and self.Name == "DetectionRemote" then return nil end
    return old(self, ...)
end)

OrionLib:Init()
