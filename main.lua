-- [[ 99 NIGHTS OVERLORD: MODULE 1 - VISUALS ]]
local OrionLib = loadstring(game:HttpGet(('https://githubusercontent.com')))()
local Window = OrionLib:MakeWindow({Name = "👑 99 Nights | OVERLORD HUB", HidePremium = false, SaveConfig = true, ConfigFolder = "Overlord99"})

-- [[ VISUALS TAB ]]
local VisTab = Window:MakeTab({Name = "Visuals & ESP", Icon = "rbxassetid://4483345906", PremiumOnly = false})

VisTab:AddSection({Name = "World Enhancements"})

-- NIGHT SKIP (FULLBRIGHT)
VisTab:AddButton({
	Name = "Night Skip (FullBright & No Fog)",
	Callback = function()
        local Lighting = game:GetService("Lighting")
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
        OrionLib:MakeNotification({Name = "Visuals", Content = "Night Vision Enabled!", Time = 3})
  	end    
})

VisTab:AddSection({Name = "Item & Entity ESP"})

-- UNIVERSAL ESP TOGGLE
VisTab:AddToggle({
	Name = "Enable Item ESP (Eggs, Chests, Gems)",
	Default = false,
	Callback = function(Value)
		_G.ESPEnabled = Value
		while _G.ESPEnabled do
			pcall(function()
				for _, v in pairs(game.Workspace:GetDescendants()) do
					if v:IsA("BasePart") or v:IsA("MeshPart") then
						local name = v.Name:lower()
						-- Logic to decide color based on item type
						if (name:find("egg") or name:find("easter")) and not v:FindFirstChild("OverlordESP") then
							local h = Instance.new("Highlight", v)
							h.Name = "OverlordESP"
							h.FillColor = Color3.fromRGB(0, 255, 0) -- Green for Eggs
						elseif (name:find("chest") or name:find("treasure")) and not v:FindFirstChild("OverlordESP") then
							local h = Instance.new("Highlight", v)
							h.Name = "OverlordESP"
							h.FillColor = Color3.fromRGB(255, 255, 0) -- Yellow for Chests
						elseif (name:find("diamond") or name:find("gem")) and not v:FindFirstChild("OverlordESP") then
							local h = Instance.new("Highlight", v)
							h.Name = "OverlordESP"
							h.FillColor = Color3.fromRGB(0, 255, 255) -- Cyan for Diamonds
						end
					end
				end
			end)
			task.wait(5) -- Refreshes every 5 seconds to prevent lag
		end
        -- Clean up ESP when toggled off
        if not Value then
            for _, v in pairs(game.Workspace:GetDescendants()) do
                if v:FindFirstChild("OverlordESP") then v.OverlordESP:Destroy() end
            end
        end
	end    
})

OrionLib:Init()
