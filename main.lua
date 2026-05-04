-- [[ VLITZZY HUB: INSANE EDITION 2026 ]] --
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Vlitzzy Hub | Grow a Garden 2.0",
   LoadingTitle = "Executing Inane Exploits...",
   LoadingSubtitle = "by Christopher A. (Vlitzzy)",
   ConfigurationSaving = { Enabled = true, Folder = "VlitzzyHub" }
})

-- [[ GLOBAL VARIABLES ]] --
_G.AutoFarm = false
_G.AutoHatch = false
_G.AutoSell = false
_G.SelectedEgg = "Basic"

-- [[ 1. MAIN FARMING TAB ]] --
local FarmTab = Window:CreateTab("God Farm", 4483362458)

FarmTab:CreateToggle({
   Name = "Instant Remote Harvest (No Cooldown)",
   CurrentValue = false,
   Callback = function(Value)
      _G.AutoFarm = Value
      task.spawn(function()
         while _G.AutoFarm do
            -- Beast Hub Logic: Direct Remote Access
            for _, plant in pairs(workspace.Plots[game.Players.LocalPlayer.Name]:GetChildren()) do
               if plant:FindFirstChild("Stage") and plant.Stage.Value == "Mature" then
                  game:GetService("ReplicatedStorage").Remotes.Harvest:FireServer(plant)
               end
            end
            task.wait() -- Extreme speed
         end
      end)
   end,
})

-- [[ 2. PETS & MUTATIONS TAB ]] --
local PetTab = Window:CreateTab("Pets & Mutations", 4483362458)

PetTab:CreateDropdown({
   Name = "Select Egg",
   Options = {"Basic", "Rare", "Easter 2026", "Divine"},
   CurrentOption = "Basic",
   Callback = function(Option) _G.SelectedEgg = Option end,
})

PetTab:CreateToggle({
   Name = "Auto-Hatch (Skip Animation)",
   Callback = function(Value)
      _G.AutoHatch = Value
      task.spawn(function()
         while _G.AutoHatch do
            game:GetService("ReplicatedStorage").Remotes.BuyEgg:InvokeServer(_G.SelectedEgg)
            task.wait(0.1)
         end
      end)
   end,
})

-- [[ 3. PERFORMANCE & VISUALS ]] --
local VisualTab = Window:CreateTab("Visuals / Perf", 4483362458)

VisualTab:CreateButton({
   Name = "Super Performance Mode (No Lag)",
   Callback = function()
      for _, v in pairs(game:GetService("Workspace"):GetDescendants()) do
         if v:IsA("Texture") or v:IsA("Decal") then v:Destroy() end
      end
      game:GetService("Lighting").GlobalShadows = false
   end,
})
