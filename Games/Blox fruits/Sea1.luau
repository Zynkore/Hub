local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

local Options = Library.Options
local Toggles = Library.Toggles

local Window = Library:CreateWindow({
  Title = "Zynkore Hub | Blox fruits",
  Footer = "by Zynkore | v1.0.0 BETA",
  NotifySide = "Right",
  ShowCustomCursor = false
})
function ccloneref(Ref)
  return (cloneref and cloneref(Ref) or Ref)
end
local TweenModule = loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Modules/Blox%20fruits/Tween.luau"))()
local GeneralModule = loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Modules/Blox%20fruits/General.luau"))()
local Codes = ccloneref(game:GetService("HttpService")):JSONDecode(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Modules/Blox%20fruits/Codes.json"))
local MonList = loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Modules/Blox%20fruits/Mon%20list/Sea1.luau"))()
task.spawn(function()
  while not Library.Unloaded do
    pcall(function()
      MonList = loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Modules/Blox%20fruits/Mon%20list/Sea1.luau"))()
    end)
    task.wait(1.5)
  end
end)

local Workspace = ccloneref(game:GetService("Workspace"))
local Players = ccloneref(game:GetService("Players"))
local ReplicatedStorage = ccloneref(game:GetService("ReplicatedStorage"))

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character
local Humanoid = Character and Character:FindFirstChild("Humanoid")
local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
LocalPlayer.CharacterAdded:Connect(function(Char)
  Character = Char
  Humanoid = Character:WaitForChild("Humanoid")
  HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
  TweenModule:StopTween()
end)

local Data = LocalPlayer:WaitForChild("Data")
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Enemies = Workspace:WaitForChild("Enemies")
local CommF_ = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")

local Net = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net")
local RegisterAttack = Net:WaitForChild("RE/RegisterAttack")
local RegisterHit = Net:WaitForChild("RE/RegisterHit")

local COMBAT_REMOTE_THREAD = false
local HIT_FUNCTION = nil
pcall(function()
  COMBAT_REMOTE_THREAD = require(Net.Parent.Flags).COMBAT_REMOTE_THREAD or false
end)
pcall(function()
  if getsenv then
    HIT_FUNCTION = (getmenv or getsenv)(Net)._G.SendHitsToServer
  end
end)

function GetNearestMon(MonName)
  local MinDist = math.huge
  local Nearest = nil
  if not (Humanoid and Humanoid.Health > 0 and HumanoidRootPart) then
    return nil
  end
  for _, Mon in pairs(Enemies:GetChildren()) do
    if Mon.Name:find(MonName, 1, true) then
      local Hum = Mon:FindFirstChild("Humanoid")
      local HRP = Mon:FindFirstChild("HumanoidRootPart")
      if Hum and HRP and Hum.Health > 0 and not Mon:GetAttribute("IsBoss") then
        local Dist = (HRP.Position - HumanoidRootPart.Position).Magnitude
        if Dist < MinDist then
          MinDist = Dist
          Nearest = Mon
        end
      end
    end
  end
  return Nearest
end

function GetTool(ToolList)
  local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
  for _, ToolName in ipairs(ToolList) do
    local Tool = Character and Character:FindFirstChild(ToolName)
    if Tool and Tool:IsA("Tool") then
      return Tool, true
    end
  end
  if Backpack then
    for _, ToolName in ipairs(ToolList) do
      local Tool = Backpack:FindFirstChild(ToolName)
      if Tool and Tool:IsA("Tool") then
        return Tool, false
      end
    end
  end
  return nil, false
end

local InfoTab = Window:AddTab("Info", "user")
local QuestGroup = InfoTab:AddLeftGroupbox("Quest", "scroll")
local QuestLabel = QuestGroup:AddLabel({
  Text = "Loading...",
  DoesWrap = true
})
task.spawn(function()
  while not Library.Unloaded do
    local Info = MonList:GetMon(Data:WaitForChild("Level").Value)
    local Text = ` Quest Title: {Info.QuestTitle or "Waiting..."}\n Quest Level: {tostring(Info.QuestLevel)}\n Mon name: {Info.MonName}`
    pcall(function()
      QuestLabel:SetText(Text)
    end)
    task.wait(1)
  end
end)

local MainTab = Window:AddTab("Main", "house")
local ToolGroup = MainTab:AddLeftGroupbox("Tool", "wrench")
local Tools = {
  Melee = {
    "Godhuman",
    "Combat",
    "Dark Step",
    "Electric Claw",
    "Dragon Claw",
    "Superhuman",
    "Death Step",
    "Sharkman Karate",
    "Dragon Talon",
    "Sanguine Art"
  }
}
local Fighting_style = "Melee"
ToolGroup:AddDropdown("FightingStyle", {
  Text = "Fighting style",
  Tooltip = "Select only one.",
  Values = {"Melee"},
  Default = 1,
  Callback = function(V)
    Fighting_style = V
  end
})

local Auto_buso = true
ToolGroup:AddToggle("AutoBuso", {
  Text = "Auto Buso",
  Default = true,
  Callback = function(V)
    Auto_buso = V
  end
})
task.spawn(function()
  while not Library.Unloaded do
    if Auto_buso and Character and not Character:FindFirstChild("HasBuso") then
      pcall(function()
        CommF_:InvokeServer("Buso")
      end)
    end
    task.wait(0.5)
  end
end)
local FarmGroup = MainTab:AddRightGroupbox("Farm", "swords")

local LastAttack = 0
local TweenSpeed = 200
local AttackDelay = 0.1
local Farm_distance = 17
local Bring_mons = false
local BringDistance = 350
local Bring_mobs_to_safe_pos = false
local Bring_mobs_to_safe_pos_distance = 12
local Ignore_quest_distance = false
local Ignore_special_island_distance = false
local Multi_attack = false
local Multi_attack_distance = 60
local Mon_per_attack = 3
local Portals = {
  {
    Name = "Underwater",
    Origin = Vector3.new(3976.67676, 3.07105947, -1694.46082),
    Entrance = Vector3.new(61163.8515625, 11.68000793457, 1819.7840576172),
    Axis = "X",
    Min = 30000
  },
  {
    Name = "Sky",
    Origin = Vector3.new(-4187.12695, 1095.42651, -401.034576),
    Entrance = Vector3.new(-6023.5766601562, 5469.7197265625, 2203.3083496094),
    Axis = "Y",
    Min = 3000
  }
}
local Auto_farm_level = false
FarmGroup:AddToggle("AutoFarmLevel", {
  Text = "Auto farm level",
  Default = false,
  Callback = function(V)
    Auto_farm_level = V
    if not Auto_farm_level then
      TweenModule:StopTween()
      if Character then
        for _, Part in pairs(Character:GetDescendants()) do
          if Part:IsA("BasePart") and Part.Name ~= "HumanoidRootPart" then
            Part.CanCollide = true
          end
        end
      end
      return
    end
    task.spawn(function()
      while Auto_farm_level do
        local Success, Error = pcall(function()
          if not (Humanoid and Humanoid.Health > 0 and HumanoidRootPart) then
            return
          end
          for _, Part in pairs(Character:GetDescendants()) do
            if Part:IsA("BasePart") and Part.CanCollide then
              Part.CanCollide = false
            end
          end
          local MonConfig = MonList:GetMon(Data:WaitForChild("Level").Value)
          if not Auto_farm_level then
            return
          end
          for _, Portal in ipairs(Portals) do
            local TargetInside = MonConfig.QuestCFrame.Position[Portal.Axis] > Portal.Min
            local PlayerInside = HumanoidRootPart.Position[Portal.Axis] > Portal.Min
            if TargetInside and not PlayerInside then
              if not Ignore_special_island_distance and (HumanoidRootPart.Position - Portal.Origin).Magnitude > 10 then
                TweenModule:TweenTo({HumanoidRootPart, TweenSpeed, CFrame.new(Portal.Origin)})
              else
                TweenModule:StopTween()
                CommF_:InvokeServer("requestEntrance", Portal.Entrance)
                task.wait(0.2)
              end
              return
            end
          end
          local TrackedQuestFrame = PlayerGui:FindFirstChild("TrackedQuestFrame")
          local TrackedFrame = TrackedQuestFrame and TrackedQuestFrame:FindFirstChild("Frame")
          local TrackedHeader = TrackedFrame and TrackedFrame:FindFirstChild("header")
          local TrackedLabel = TrackedHeader and TrackedHeader:FindFirstChild("textLabel")
          local HUDRoot = PlayerGui:FindFirstChild("HUDRoot")
          local HUDRootRoot = HUDRoot and HUDRoot:FindFirstChild("Root")
          local HUD = HUDRootRoot and HUDRootRoot:FindFirstChild("HUD")
          local CoreSafeArea = HUD and HUD:FindFirstChild("CoreSafeArea")
          local QuestWindow = CoreSafeArea and CoreSafeArea:FindFirstChild("QuestWindow")
          local QuestTitleLabel = QuestWindow and QuestWindow:FindFirstChild("Title_1")
          local QuestText = ""
          if TrackedLabel then
            QuestText = TrackedLabel.Text
          elseif QuestTitleLabel then
            QuestText = QuestTitleLabel.Text
          end
          local HasCorrectQuest = QuestText:sub(1, #QuestText - 6) == MonConfig.QuestTitle
          if HasCorrectQuest then
            local SafeStand = MonConfig.MonCFrame.Position
            local PullPos = HumanoidRootPart.Position - Vector3.new(0, Farm_distance, 0)
            if Bring_mons and Bring_mobs_to_safe_pos then
              PullPos = SafeStand - Vector3.new(0, Bring_mobs_to_safe_pos_distance, 0)
            end
            if Bring_mons then
              if sethiddenproperty then
                sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge)
                sethiddenproperty(LocalPlayer, "MaxSimulationRadius", math.huge)
              end
            end
            local Brought = 0
            local Alive = {}
            for _, Mon in pairs(Enemies:GetChildren()) do
              local MonHRP = Mon:FindFirstChild("HumanoidRootPart")
              local MonHum = Mon:FindFirstChild("Humanoid")
              if Mon.Name:find(MonConfig.MonName, 1, true) and MonHRP and MonHum and MonHum.Health > 0 and not Mon:GetAttribute("IsBoss") then
                table.insert(Alive, Mon)
                for _, Part in pairs(Mon:GetDescendants()) do
                  if Part:IsA("BasePart") then
                    Part.CanCollide = false
                  end
                end
                if Bring_mons then
                  local Distance = (MonHRP.Position - PullPos).Magnitude
                  if Distance <= BringDistance then
                    Brought = Brought + 1
                    local OldBV = MonHRP:FindFirstChild("PullBV")
                    if OldBV then
                      OldBV:Destroy()
                    end
                    local BP = MonHRP:FindFirstChild("PullBP")
                    if not BP then
                      BP = Instance.new("BodyPosition")
                      BP.Name = "PullBP"
                      BP.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                      BP.P = 30000
                      BP.D = 800
                      BP.Parent = MonHRP
                    end
                    BP.Position = PullPos
                    MonHRP.CanCollide = false
                    MonHRP.AssemblyLinearVelocity = Vector3.zero
                  end
                end
              end
            end
            table.sort(Alive, function(A, B)
              return (A.HumanoidRootPart.Position - HumanoidRootPart.Position).Magnitude < (B.HumanoidRootPart.Position - HumanoidRootPart.Position).Magnitude
            end)
            local SafeMode = Bring_mons and Bring_mobs_to_safe_pos and Brought > 0
            local NearestMon = GetNearestMon(MonConfig.MonName)
            if NearestMon and NearestMon:FindFirstChild("Humanoid") and NearestMon.Humanoid.Health > 0 and NearestMon:FindFirstChild("HumanoidRootPart") then
              local _, MonRotY = NearestMon.HumanoidRootPart.CFrame:ToOrientation()
              local StandPos = NearestMon.HumanoidRootPart.Position + Vector3.new(0, Farm_distance, 0)
              if SafeMode then
                StandPos = SafeStand
              end
              local TargetCFrame = CFrame.new(StandPos) * CFrame.Angles(0, MonRotY, 0)
              local Dist = (HumanoidRootPart.Position - TargetCFrame.Position).Magnitude
              TweenModule:TweenTo({HumanoidRootPart, TweenSpeed, TargetCFrame})
              if Dist <= 15 then
                HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, MonRotY, 0)
                local Tool, Equipped = GetTool(Tools[Fighting_style])
                if Tool and not Equipped then
                  Humanoid:EquipTool(Tool)
                elseif Tool and not Humanoid.Sit and (tick() - LastAttack) > AttackDelay then
                  local HRP = NearestMon.HumanoidRootPart
                  local Targets = {{NearestMon, HRP}}
                  if Multi_attack then
                    for _, Mon in pairs(Alive) do
                      if #Targets >= Mon_per_attack then
                        break
                      end
                      local MonHRP = Mon:FindFirstChild("HumanoidRootPart")
                      if Mon ~= NearestMon and MonHRP and (MonHRP.Position - HumanoidRootPart.Position).Magnitude <= Multi_attack_distance then
                        table.insert(Targets, {Mon, MonHRP})
                      end
                    end
                  end
                  if COMBAT_REMOTE_THREAD and HIT_FUNCTION then
                    local Others = {}
                    for Index = 2, #Targets do
                      table.insert(Others, Targets[Index])
                    end
                    RegisterAttack:FireServer(0.100)
                    HIT_FUNCTION(HRP, Others)
                  else
                    local Token = GeneralModule:GetToken()
                    RegisterAttack:FireServer(0.100)
                    RegisterHit:FireServer(HRP, Targets, nil, Token)
                  end
                  LastAttack = tick()
                end
              end
            else
              if (HumanoidRootPart.Position - MonConfig.MonCFrame.Position).Magnitude > 3 then
                TweenModule:TweenTo({HumanoidRootPart, TweenSpeed, MonConfig.MonCFrame})
              end
            end
          else
            if Ignore_quest_distance or (HumanoidRootPart.Position - MonConfig.QuestCFrame.Position).Magnitude <= 10 then
              CommF_:InvokeServer("StartQuest", MonConfig.QuestName, MonConfig.QuestLevel)
            else
              TweenModule:TweenTo({HumanoidRootPart, TweenSpeed, MonConfig.QuestCFrame})
            end
          end
        end)
        if not Success then
          warn("[Zynkore]", Error)
        end
        task.wait()
      end
    end)
  end
})

FarmGroup:AddToggle("IgnoreQuestDistance", {
  Text = "Ignore quest distance",
  Tooltip = "Start quest without going to the NPC",
  Default = false,
  Callback = function(V)
    Ignore_quest_distance = V
  end
})

FarmGroup:AddToggle("IgnoreSpecialIslandDistance", {
  Text = "Ignore special island distance",
  Tooltip = "Enter special islands without going to the portal",
  Default = false,
  Callback = function(V)
    Ignore_special_island_distance = V
  end
})
FarmGroup:AddDivider()
FarmGroup:AddToggle("MultiAttack", {
  Text = "Multi attack",
  Tooltip = "Hit all nearby mobs at once",
  Default = false,
  Callback = function(V)
    Multi_attack = V
  end
})

local MultiAttackBox = FarmGroup:AddDependencyBox()
MultiAttackBox:AddSlider("MonPerAttack", {
  Text = "Mon per attack",
  Default = 3,
  Min = 1,
  Max = 10,
  Rounding = 0,
  Callback = function(V)
    Mon_per_attack = V
  end
})
MultiAttackBox:AddSlider("MultiAttackDistance", {
  Text = "Multi attack distance",
  Default = 60,
  Min = 10,
  Max = 200,
  Rounding = 0,
  Callback = function(V)
    Multi_attack_distance = V
  end
})
MultiAttackBox:SetupDependencies({{Toggles.MultiAttack, true}})
local ShopTab = Window:AddTab("Shop", "shopping-cart")
local AbilityGroup = ShopTab:AddLeftGroupbox("Ability Teacher", "graduation-cap")

AbilityGroup:AddButton({
  Text = "Buy Geppo (Air Jump)",
  Tooltip = "Price: 10.000",
  Func = function()
    CommF_:InvokeServer("BuyHaki", "Geppo")
  end
})
AbilityGroup:AddButton({
  Text = "Buy Buso (Aura)",
  Tooltip = "Price: 25.000",
  Func = function()
    CommF_:InvokeServer("BuyHaki", "Buso")
  end
})
AbilityGroup:AddButton({
  Text = "Buy Soru (Flash Step)",
  Tooltip = "Price: 100.000",
  Func = function()
    CommF_:InvokeServer("BuyHaki", "Soru")
  end
})
local StatsTab = Window:AddTab("Stats", "list")
local StatsConfigGroup = StatsTab:AddLeftGroupbox("Config", "sliders-horizontal")

local StatsList = {"Melee", "Defense", "Sword", "Gun", "Demon Fruit"}
local StatsConfig = {
  ["Melee"] = true,
  ["Defense"] = false,
  ["Sword"] = false,
  ["Gun"] = false,
  ["Demon Fruit"] = false
}
local Stats_Points = 0
local Auto_add_stats_points = false
StatsConfigGroup:AddSlider("StatsPoints", {
  Text = "Points to keep",
  Default = 0,
  Min = 0,
  Max = 3000,
  Rounding = 0,
  Callback = function(V)
    Stats_Points = V
  end
})
StatsConfigGroup:AddToggle("AutoAddStats", {
  Text = "Auto add points",
  Default = false,
  Callback = function(V)
    Auto_add_stats_points = V
  end
})

local StatsToAddGroup = StatsTab:AddRightGroupbox("To add", "plus")
for _, StatName in ipairs(StatsList) do
  StatsToAddGroup:AddToggle("Stat" .. StatName:gsub(" ", ""), {
    Text = StatName,
    Default = StatsConfig[StatName],
    Callback = function(V)
      StatsConfig[StatName] = V
    end
  })
end
task.spawn(function()
  while not Library.Unloaded do
    if Auto_add_stats_points then
      local Spendable = Data:WaitForChild("Points").Value - Stats_Points
      local Enabled = {}
      for _, StatName in ipairs(StatsList) do
        if StatsConfig[StatName] then
          table.insert(Enabled, StatName)
        end
      end
      if Spendable > 0 and #Enabled > 0 then
        local PerStat = math.floor(Spendable / #Enabled)
        local Remainder = Spendable - PerStat * #Enabled
        for Index, StatName in ipairs(Enabled) do
          local Amount = PerStat + (Index == 1 and Remainder or 0)
          if Amount > 0 then
            CommF_:InvokeServer("AddPoint", StatName, Amount)
          end
        end
      end
    end
    task.wait(0.5)
  end
end)
local SettingsTab = Window:AddTab("Settings", "settings")
local GeneralGroup = SettingsTab:AddLeftGroupbox("General", "settings")

GeneralGroup:AddSlider("TweenSpeed", {
  Text = "Tween speed",
  Default = 180,
  Min = 45,
  Max = 200,
  Rounding = 0,
  Callback = function(V)
    TweenSpeed = V
  end
})
GeneralGroup:AddSlider("AttackDelay", {
  Text = "Attack delay",
  Default = 0.1,
  Min = 0,
  Max = 1.5,
  Rounding = 1,
  Callback = function(V)
    AttackDelay = V
  end
})
GeneralGroup:AddSlider("FarmDistance", {
  Text = "Farm distance",
  Default = 17,
  Min = 1,
  Max = 24,
  Rounding = 0,
  Callback = function(V)
    Farm_distance = V
  end
})

local BringGroup = SettingsTab:AddRightGroupbox("Bring mobs", "magnet")
BringGroup:AddToggle("BringMobs", {
  Text = "Bring mobs",
  Default = false,
  Callback = function(V)
    Bring_mons = V
    if not V then
      for _, Mon in pairs(Enemies:GetChildren()) do
        local HRP = Mon:FindFirstChild("HumanoidRootPart")
        if HRP then
          local BV = HRP:FindFirstChild("PullBV")
          if BV then
            BV:Destroy()
          end
          local BP = HRP:FindFirstChild("PullBP")
          if BP then
            BP:Destroy()
          end
        end
      end
    end
  end
})

local BringBox = BringGroup:AddDependencyBox()
BringBox:AddSlider("BringDistance", {
  Text = "Bring mobs distance",
  Default = 350,
  Min = 50,
  Max = 1500,
  Rounding = 0,
  Callback = function(V)
    BringDistance = V
  end
})
BringBox:AddToggle("BringSafePos", {
  Text = "Bring mobs to safe pos",
  Tooltip = "Prevent kill stealers",
  Default = false,
  Callback = function(V)
    Bring_mobs_to_safe_pos = V
  end
})
BringBox:SetupDependencies({{Toggles.BringMobs, true}})

local SafePosBox = BringGroup:AddDependencyBox()
SafePosBox:AddSlider("BringSafePosDistance", {
  Text = "Bring mobs safe pos distance",
  Default = 12,
  Min = 1,
  Max = 24,
  Rounding = 0,
  Callback = function(V)
    Bring_mobs_to_safe_pos_distance = V
  end
})
SafePosBox:SetupDependencies({
  {Toggles.BringMobs, true},
  {Toggles.BringSafePos, true}
})

local UITab = Window:AddTab("UI Settings", "wrench")
local MenuGroup = UITab:AddLeftGroupbox("Menu", "wrench")

MenuGroup:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
  Default = "LeftShift",
  NoUI = true,
  Text = "Menu keybind"
})
MenuGroup:AddButton("Unload", function()
  Library:Unload()
end)

Library.ToggleKeybind = Options.MenuKeybind

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({"MenuKeybind"})
ThemeManager:SetFolder("Zynkore Hub")
SaveManager:SetFolder("Zynkore Hub/Blox fruits")
SaveManager:SetSubFolder("Sea1")
SaveManager:BuildConfigSection(UITab)
ThemeManager:ApplyToTab(UITab)
SaveManager:LoadAutoloadConfig()
Library:Notify({
  Title = "Info",
  Description = "Hub loaded!",
  Time = 3
})
