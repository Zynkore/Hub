local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()
local Window = WindUI:CreateWindow({
  Title = "Zynkore Hub | Blox fruits",
  Author = "By Zynkore",
  Folder = "Zynkore Hub/Blox fruits/Sea1",
  Size = UDim2.fromOffset(580, 460),
  MinSize = Vector2.new(560, 350),
  MaxSize = Vector2.new(850, 560),
  ToggleKey = Enum.KeyCode.LeftShift,
  Transparent = true,
  Theme = "Dark",
  Resizable = true,
  SideBarWidth = 200,
  BackgroundImageTransparency = 0.42,
  HideSearchBar = true,
  ScrollBarEnabled = false,
  User = {
    Enabled = true,
    Anonymous = true,
    Callback = function()
    end
  }
})
Window:EditOpenButton({
  Title = "Open Hub UI",
  Icon = "monitor",
  CornerRadius = UDim.new(0,16),
  StrokeThickness = 2,
  Color = ColorSequence.new(
    Color3.fromHex("FF0F7B"), 
    Color3.fromHex("F89B29")
  ),
  OnlyMobile = false,
  Enabled = true,
  Draggable = true
})

Window:Tag({
  Title = "v1.0.0",
  Icon = "github",
  Color = Color3.fromHex("#30ff6a"),
  Radius = 4
})

Window:Tag({
  Title = "BETA",
  Icon = "cat",
  Color = Color3.fromHex("#30ff6a"),
  Radius = 4
})

local TweenSpeed = 225
local AttackDelay = 0.2
local Bring_mons = false
local BringDistance = 350

function ccloneref(Ref)
  return (cloneref and cloneref(Ref) or Ref)
end
local TweenModule = loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Modules/Blox%20fruits/Tween.luau"))()
local GeneralModule = loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Modules/Blox%20fruits/General.luau"))()
local Codes = ccloneref(game:GetService("HttpService")):JSONDecode(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Modules/Blox%20fruits/Codes.json"))
local MonList = loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Modules/Blox%20fruits/Mon%20list/Sea1.luau"))()

local Workspace = ccloneref(game:GetService("Workspace"))
local Players = ccloneref(game:GetService("Players"))
local ReplicatedStorage = ccloneref(game:GetService("ReplicatedStorage"))
local RunService = ccloneref(game:GetService("RunService"))

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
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

local AttackCombo = 1
local LastAttack = 0
function GetNearestMon(MonName)
  local MinDist = math.huge
  local Nearest = nil
  for _, Mon in pairs(Enemies:GetChildren()) do
    if Mon.Name:find(MonName, 1, true) and Mon:FindFirstChild("Humanoid") then
      if Mon.Humanoid.Health > 0 then
        if Mon:FindFirstChild("HumanoidRootPart") then
          if Humanoid and Humanoid.Health > 0 and HumanoidRootPart then
            if (Mon.HumanoidRootPart.CFrame.Position - HumanoidRootPart.CFrame.Position).Magnitude < MinDist then
              MinDist = (Mon.HumanoidRootPart.CFrame.Position - HumanoidRootPart.CFrame.Position).Magnitude
              Nearest = Mon
            end
          end
        end
      end
    end
  end
  return Nearest
end

function GetTool(ToolList)
  local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
  for _, ToolName in ipairs(ToolList) do
    local Tool = Character:FindFirstChild(ToolName)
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

local InfoTab = Window:Tab({
  Title = "Info",
  Icon = "user",
  Locked = false
})
InfoTab:Section({
  Title = "Quest"
})

local TempMonInfo = MonList:GetMon(Data:WaitForChild("Level").Value)
print(typeof(TempMonInfo))
if typeof(TempMonInfo) == "table" then
  
  local QuestInfoParagraph = InfoTab:Paragraph({
    Title = "Quest info (Info Returned)",
    Desc = ` Quest Title: {TempMonInfo.QuestTitle ~= nil and TempMonInfo.QuestTitle or "Waiting quest title"}\n Quest Level: {tostring(TempMonInfo.QuestLevel)}\n Mon name: {TempMonInfo.MonName}`
  })
  task.spawn(function()
    while true do
      TempMonInfo = MonList:GetMon(Data:WaitForChild("Level").Value)
      QuestInfoParagraph:SetDesc(` Quest Title: {TempMonInfo.QuestTitle ~= nil and TempMonInfo.QuestTitle or "Waiting quest title"}\n Quest Level: {tostring(TempMonInfo.QuestLevel)}\n Mon name: {TempMonInfo.MonName}`)
      task.wait(0.8)
    end
  end)
end

local MainTab = Window:Tab({
  Title = "Main",
  Icon = "house",
  Locked = false
})
MainTab:Select()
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
MainTab:Dropdown({
  Title = "Fighting style",
  Desc = "Select only one.",
  Values = {"Melee"},
  Value = "Melee",
  Callback = function(V)
    Fighting_style = V
  end
})
local Auto_buso = true
MainTab:Toggle({
  Title = "Auto Buso",
  Value = true,
  Callback = function(V)
    Auto_buso = V
    while Auto_buso do
      if Character then
        if not Character:FindFirstChild("HasBuso") then
          CommF_:InvokeServer("Buso")
        end
      end
      task.wait()
    end
  end
})
MainTab:Section({ 
  Title = "Farm"
})

local Bring_mobs_to_safe_pos_distance = 12
local Farm_distance = 17
local Ignore_quest_distance = false
local Bring_mobs_to_safe_pos = false
local Auto_farm_level = false
MainTab:Toggle({
  Title = "Auto farm level",
  Value = false,
  Callback = function(V)
    Auto_farm_level = V
    if not V then
      TweenModule:StopTween()
      for _, Part in pairs(Character:GetDescendants()) do
        if Part:IsA("BasePart") and Part.Name ~= "HumanoidRootPart" then
          Part.CanCollide = true
        end
      end
      return
    end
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
        if not Auto_farm_level then return end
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
        if TrackedLabel ~= nil then
          QuestText = TrackedLabel.Text
        elseif QuestTitleLabel ~= nil then
          QuestText = QuestTitleLabel.Text
        end
        if QuestText:sub(1, #QuestText - 6) == MonConfig.QuestTitle then
          local SafeStand = MonConfig.MonCFrame.Position
          local PullPos = HumanoidRootPart.Position - Vector3.new(0, Farm_distance, 0)
          if Bring_mons and Bring_mobs_to_safe_pos then
            PullPos = SafeStand - Vector3.new(0, Bring_mobs_to_safe_pos_distance, 0)
          end
          if Bring_mons and sethiddenproperty then
            sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge)
          end
          local Brought = 0
          for _, Mon in pairs(Enemies:GetChildren()) do
            local MonHRP = Mon:FindFirstChild("HumanoidRootPart")
            local MonHum = Mon:FindFirstChild("Humanoid")
            if Mon.Name:find(MonConfig.MonName, 1, true) and MonHRP and MonHum and MonHum.Health > 0 and not Mon:GetAttribute("IsBoss") then
              for _, Part in pairs(Mon:GetDescendants()) do
                if Part:IsA("BasePart") and Part.CanCollide then
                  Part.CanCollide = false
                end
              end
              if Bring_mons then
                local Offset = PullPos - MonHRP.Position
                if Offset.Magnitude <= BringDistance then
                  Brought = Brought + 1
                  local BV = MonHRP:FindFirstChild("PullBV")
                  if not BV then
                    BV = Instance.new("BodyVelocity")
                    BV.Name = "PullBV"
                    BV.Velocity = Vector3.new(0, 0, 0)
                    BV.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    BV.P = 10000
                    BV.Parent = MonHRP
                  end
                  if Offset.Magnitude > 2 then
                    BV.Velocity = Offset.Unit * math.min(Offset.Magnitude * 8, 300)
                  else
                    BV.Velocity = Vector3.new(0, 0, 0)
                  end
                end
              end
            end
          end
          local SafeMode = Bring_mons and Bring_mobs_to_safe_pos and Brought > 0
          local NearestMon = GetNearestMon(MonConfig.MonName)
          if NearestMon and NearestMon:FindFirstChild("Humanoid") and NearestMon.Humanoid.Health > 0 and NearestMon:FindFirstChild("HumanoidRootPart") and not NearestMon:GetAttribute("IsBoss") then
            local _, RotY, _ = HumanoidRootPart.CFrame:ToOrientation()
            local StandPos = NearestMon.HumanoidRootPart.Position + Vector3.new(0, Farm_distance, 0)
            if SafeMode then
              StandPos = SafeStand
            end
            local TargetCFrame = CFrame.new(StandPos) * CFrame.Angles(0, RotY, 0)
            local Dist = (HumanoidRootPart.Position - TargetCFrame.Position).Magnitude
            if Dist > 4 then
              TweenModule:TweenTo({
                HumanoidRootPart,
                TweenSpeed,
                TargetCFrame
              })
            else
              local Tool, Equipped = GetTool(Tools[Fighting_style])
              if Tool ~= nil and not Equipped then
                Humanoid:EquipTool(Tool)
              elseif Tool ~= nil and (tick() - LastAttack) > AttackDelay then
                local HRP = NearestMon.HumanoidRootPart
                local Token = GeneralModule:GetToken()
                RegisterAttack:FireServer(0.4, AttackCombo)
                RegisterHit:FireServer(HRP, {{NearestMon, HRP}}, nil, Token)
                AttackCombo = AttackCombo >= 4 and 1 or AttackCombo + 1
                LastAttack = tick()
              end
            end
          else
            if (HumanoidRootPart.Position - MonConfig.MonCFrame.Position).Magnitude > 3 then
              TweenModule:TweenTo({
                HumanoidRootPart,
                TweenSpeed,
                MonConfig.MonCFrame
              })
            end
          end
        else
          if Ignore_quest_distance or (HumanoidRootPart.CFrame.Position - MonConfig.QuestCFrame.Position).Magnitude <= 10 then
            CommF_:InvokeServer("StartQuest", MonConfig.QuestName, MonConfig.QuestLevel)
            if not Auto_farm_level then return end
          else
            TweenModule:TweenTo({
              HumanoidRootPart,
              TweenSpeed,
              MonConfig.QuestCFrame
            })
          end
        end
      end)
      if not Success then
        warn(Error)
      end
      task.wait()
    end
  end
})

MainTab:Toggle({
  Title = "Ignore quest distance",
  Desc = "Start quest without going to the NPC",
  Value = false,
  Callback = function(V)
    Ignore_quest_distance = V
  end
})

local ShopTab = Window:Tab({
  Title = "Shop",
  Icon = "shopping-cart",
  Locked = false
})
ShopTab:Section({ 
  Title = "Ability Teacher"
})

ShopTab:Button({
  Title = "Buy Geppo",
  Desc = "Price: 10.000",
  Callback = function()
    CommF_:InvokeServer("BuyHaki", "Geppo")
  end
})

ShopTab:Button({
  Title = "Buy Buso (Aura)",
  Desc = "Price: 25.000",
  Callback = function()
    CommF_:InvokeServer("BuyHaki", "Buso")
  end
})

ShopTab:Button({
  Title = "Buy Soru",
  Desc = "Price: 100.000",
  Callback = function()
    CommF_:InvokeServer("BuyHaki", "Soru")
  end
})

local Stats_Points = 1
local StatsConfig = {
  ["Melee"] = true
}
local StatsTab = Window:Tab({
  Title = "Stats",
  Icon = "list",
  Locked = false
})
StatsTab:Section({ 
  Title = "Config"
})
StatsTab:Slider({
  Title = "Points",
  Step = 1,
  Value = {
    Min = 1,
    Max = 3000,
    Default = 1
  },
  Callback = function(V)
    Stats_Points = V
  end
})

local Auto_add_stats_points = false
StatsTab:Toggle({
  Title = "Auto add points",
  Value = false,
  Callback = function(V)
    Auto_add_stats_points = V
    while Auto_add_stats_points do
      for Name, Value in pairs(StatsConfig) do
        if Value then
          
        end
      end
      task.wait(0.5)
    end
  end
})

StatsTab:Section({
  Title = "To add"
})
StatsTab:Toggle({
  Title = "Melee",
  Value = true,
  Callback = function(V)
    StatsConfig["Melee"] = V
  end
})


local SettingsTab = Window:Tab({
  Title = "Settings",
  Icon = "settings",
  Locked = false
})
SettingsTab:Section({ 
  Title = "General"
})

SettingsTab:Slider({
  Title = "Tween speed",
  Desc = "Studs per second",
  Step = 1,
  Value = {
    Min = 45,
    Max = 235,
    Default = 200
  },
  Callback = function(V)
    TweenSpeed = V
  end
})

SettingsTab:Slider({
  Title = "Attack delay",
  Step = 0.1,
  Value = {
    Min = 0,
    Max = 1.5,
    Default = 0.1
  },
  Callback = function(V)
    AttackDelay = V
  end
})

SettingsTab:Slider({
  Title = "Farm distance",
  Step = 1,
  Value = {
    Min = 1,
    Max = 24,
    Default = 17
  },
  Callback = function(V)
    Farm_distance = V
  end
})

SettingsTab:Slider({
  Title = "Bring mobs distance",
  Desc = "Max distance to pull mobs from",
  Step = 10,
  Value = {
    Min = 50,
    Max = 1500,
    Default = 350
  },
  Callback = function(V)
    BringDistance = V
  end
})

SettingsTab:Toggle({
  Title = "Bring mobs",
  Value = false,
  Callback = function(V)
    Bring_mons = V
    if not V then
      for _, Mon in pairs(Enemies:GetChildren()) do
        local HRP = Mon:FindFirstChild("HumanoidRootPart")
        local BV = HRP and HRP:FindFirstChild("PullBV")
        if BV then
          BV:Destroy()
        end
      end
    end
  end
})

SettingsTab:Slider({
  Title = "Bring mobs safe pos distance",
  Step = 1,
  Value = {
    Min = 1,
    Max = 24,
    Default = 12
  },
  Callback = function(V)
    Bring_mobs_to_safe_pos_distance = V
  end
})

SettingsTab:Toggle({
  Title = "Bring mobs to safe pos",
  Desc = "Prevent kill stealers",
  Value = false,
  Callback = function(V)
    Bring_mobs_to_safe_pos = V
  end
})

WindUI:Notify({
  Title = "Info: Hub loaded!",
  Duration = 3,
  Icon = "bird"
})
