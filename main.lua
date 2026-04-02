-- [[ 👑 99 NIGHTS IN THE FOREST: GOD-TIER OVERLORD HUB ]]
-- [[ VERSION: APRIL 2026 SPECIAL (KEYLESS & GITHUB READY) ]]

local OrionLib = loadstring(game:HttpGet(('https://githubusercontent.com')))()
local Window = OrionLib:MakeWindow({Name = "👑 99 Nights | OVERLORD HUB", HidePremium = false, SaveConfig = true, ConfigFolder = "Overlord99"})

-- [[ GLOBAL SETTINGS ]]
_G.BaseLocation = nil
_G.KillRange = 30
_G.ChopRange = 30
_G.BringSearch = ""

-- [[ TAB 1: VISUALS (ESP & NIGHT SKIP) ]]
local VisTab = Window:MakeTab({Name = "Visuals & ESP", Icon = "rbxassetid://4483345906"})

VisTab:AddButton({
    Name = "Night Skip (FullBright & No Fog)",
    Callback = function()
        game:GetService("Lighting").Brightness = 2
        game:GetService("Lighting").ClockTime = 14
        game:GetService("Lighting").FogEnd = 100000
        game:GetService("Lighting").GlobalShadows = false
    end    
})

VisTab:AddToggle({
    Name = "Universal ESP (Gems, Eggs, Chests)",
    Default = false,
    Callback = function(Value)
        _G.ESP = Value
        while _G.ESP do
            pcall(function()
                for _, v in pairs(game.Workspace:GetDescendants()) do
                    if v:IsA("BasePart") or v:IsA("MeshPart") then
                        local n = v.Name:lower()
                        if (n:find("egg") or n:find("chest") or n:find("gem") or n:find("diamond")) and not v:FindFirstChild("OverlordESP") then
                            local h = Instance.new("Highlight", v)
                            h.Name = "OverlordESP"
                            h.FillColor = n:find("egg") and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,255,0)
                        end
                    end
                end
            end)
            task.wait(5)
        end
        if not Value then
            for _, v in pairs(game.Workspace:GetDescendants()) do
                if v:FindFirstChild("OverlordESP") then v.OverlordESP:Destroy() end
            end
        end
    end    
})

-- [[ TAB 2: AURAS (KILL & CHOP) ]]
local AuraTab = Window:MakeTab({Name = "Overlord Auras", Icon = "rbxassetid://4483345906"})

AuraTab:AddToggle({
    Name = "Kill Aura (Universal - Incl. Deer/Bunnies)",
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

AuraTab:AddSlider({Name = "Kill Range", Min = 5, Max = 150, Default = 30, Color = Color3.fromRGB(255,0,0), Increment = 1, Callback = function(V) _G.KillRange = V end})

AuraTab:AddToggle({
    Name = "Chop Aura (Auto-Trees)",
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

AuraTab:AddSlider({Name = "Chop Range", Min = 5, Max = 150, Default = 30, Color = Color3.fromRGB(0,255,0), Increment = 1, Callback = function(V) _G.ChopRange = V end})

-- [[ TAB 3: SEARCHABLE MAGNET ]]
local LootTab = Window:MakeTab({Name = "Item Magnet", Icon = "rbxassetid://4483362458"})

LootTab:AddButton({Name = "Set Campfire (Loot Drop Point)", Callback = function() _G.BaseLocation = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame end})

LootTab:AddTextbox({Name = "Search Items (Food, Gun, Armor, Wood)", Default = "", TextDisappear = false, Callback = function(V) _G.BringSearch = V:lower() end})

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

-- [[ TAB 4: MISSIONS & SURVIVAL ]]
local SurvTab = Window:MakeTab({Name = "Survival & Missions", Icon = "rbxassetid://4483364237"})

SurvTab:AddToggle({
    Name = "Auto-Rescue Kids & Scout Eggs",
    Default = false,
    Callback = function(Value)
        _G.Mission = Value
        while _G.Mission do
            pcall(function()
                for _, v in pairs(game.Workspace:GetDescendants()) do
                    if (v.Name:lower():find("kid") or v.Name:lower():find("egg")) and v:IsA("BasePart") then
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

SurvTab:AddToggle({
    Name = "Auto-Fuel Campfire (Universal)",
    Default = false,
    Callback = function(Value)
        _G.Fuel = Value
        while _G.Fuel do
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

-- [[ TAB 5: ANTI-BAN & STEALTH ]]
local ProtectTab = Window:MakeTab({Name = "Anti-Ban", Icon = "rbxassetid://4483345906"})

ProtectTab:AddButton({
    Name = "Bypass Remote Detection",
    Callback = function()
        local mt = getrawmetatable(game)
        setreadonly(mt, false)
        local old = mt.__namecall
        mt.__namecall = newcclosure(function(self, ...)
            if getnamecallmethod() == "FireServer" and self.Name == "DetectionRemote" then return nil end
            return old(self, ...)
        end)
        OrionLib:MakeNotification({Name = "Secured", Content = "Stealth Active.", Time = 3})
    end
})
