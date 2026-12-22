local Library = nil
local Files = listfiles("")
if typeof(Files) == "table" then
	for _, File in pairs(Files) do
		if File == "Obsidian.luau" then
			Library = loadstring(readfile(File))()
			break
		end
	end
	if Library == nil then
		writefile("Obsidian.luau", game:HttpGet("https://raw.githubusercontent.com/Zynkore/Librarys/refs/heads/main/ObsidianMod.luau"))
		Library = loadstring(readfile("Obsidian.luau"))()
	end
end
local Window = Library:CreateWindow({
	Title = "mspaint",
	Footer = "version: example",
	Icon = 95816097006870,
	NotifySide = "Right",
	AlwaysOnTop = true
})

local Toggles = Library.Toggles

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CurrentCamera = Workspace.CurrentCamera
local spawned = Workspace:WaitForChild("spawned")
local players = Workspace:WaitForChild("players")

local LocalPlayer = Players.LocalPlayer
LocalPlayer.CharacterAdded:Connect(function()
	CurrentCamera = Workspace.CurrentCamera
end)
local remotes = ReplicatedStorage:WaitForChild("remotes")

local abilities = remotes:WaitForChild("abilities")
local pick = remotes:WaitForChild("pick")

local MainTab = Window:AddTab("Main", "house")
local MainTab_GroupBox_1 = MainTab:AddGroupbox({
	Side = "Left",
	Name = "Characters (Selection screen)",
	IconName = "boxes",
	Visible = true,
	Collapsed = false,
	DisableCollapsing = false
})

MainTab_GroupBox_1:AddLabel("Select an character", true)
local SelectedCharacterLabel
local SelectedCharacter = "tlels"
MainTab_GroupBox_1:AddDropdown("MainTab_GroupBox_1_SelectedCharacter", {
	Text = "Characters",
	Values = {
		Library:DropdownDivider("Normals"),
		"tlels (Tails)",
		"knicknacks (Knucles)",
		"robotnik",
		"eemie",
		"sunky (Sonic)",
		Library:DropdownDivider("Evils"),
		"sunky.mpeg (Evil sonic)",
		"tlelsMerchandise (Evil tails)",
		"and",
		"funX"
	},
	Default = "tlels (Tails)",
	Multi = false,
	Callback = function(V)
		if V == "tlels (Tails)" then -- Normals
			SelectedCharacter = "tlels"
		elseif V == "knicknacks (Knucles)" then
			SelectedCharacter = "knicknacks"
		elseif V == "robotnik" then
			SelectedCharacter = "robotnik"
		elseif V == "eemie" then
			SelectedCharacter = "eemie"
		elseif V == "sunky (Sonic)" then
			SelectedCharacter = "sunky"
		elseif V == "sunky.mpeg (Evil sonic)" then -- Evils
			SelectedCharacter = "sunky.mpeg"
		elseif V == "tlelsMerchandise (Evil tails)" then
			SelectedCharacter = "tlelsMerchandise"
		elseif V == "and" then
			SelectedCharacter = "and"
		elseif V == "funX" then
			SelectedCharacter = "funX"
		else
			SelectedCharacter = "tlels"
		end
		SelectedCharacterLabel:SetText("Selected character: " .. tostring(SelectedCharacter))
	end
})
SelectedCharacterLabel = MainTab_GroupBox_1:AddLabel("Selected character: " .. tostring(SelectedCharacter))
MainTab_GroupBox_1:AddButton({
	Text = "Set selected character", 
	Func = function()
		remotes:WaitForChild("pick"):FireServer(
			SelectedCharacter,
			true,
			"myAwesomeKeetLuigiSponsoredPassword"
		)
	end
})
local SpamSelectCharacter = false
MainTab_GroupBox_1:AddToggle("SpamSelectCharacter", {
    Text = "Spam select character",
	Callback = function(V)
		SpamSelectCharacter = V
		while SpamSelectCharacter do
			if not SpamSelectCharacter then return end
			remotes:WaitForChild("pick"):FireServer(
				SelectedCharacter,
				true,
				"myAwesomeKeetLuigiSponsoredPassword"
			)
			task.wait(0.05)
		end
	end
})
local MainTab_GroupBox_2 = MainTab:AddGroupbox({
	Side = "Right",
	Name = "Abilities",
	IconName = "boxes",
	Visible = true,
	Collapsed = false,
	DisableCollapsing = false
})

local Spam_tails_monitor_wait_time = 0.25
local Spam_tails_monitor = false
MainTab_GroupBox_2:AddToggle("Spam_tails_monitor", {
	Text = "Spam tails monitor",
	Default = false,
	Callback = function(V)
		Spam_tails_monitor = V
		while Spam_tails_monitor do
			if not Spam_tails_monitor then return end
			local origem = CurrentCamera.CFrame.Position
			local destino = origem + CurrentCamera.CFrame.LookVector * 100
			local params = RaycastParams.new()
			params.FilterType = Enum.RaycastFilterType.Exclude
			params.FilterDescendantsInstances = {
				game.Players.LocalPlayer.Character,
				spawned
			}
			local resultado = workspace:Raycast(origem, destino - origem, params)
			local pos = resultado and resultado.Position or destino
			abilities:FireServer(
				"tlelsMonitorThrow",
				pos
			)
			task.wait(Spam_tails_monitor_wait_time)
		end
	end,
	Risky = false,
	Disabled = false,
	Visible = true
})
local MainTab_DependencyBox_1 = MainTab_GroupBox_2:AddDependencyBox()
MainTab_DependencyBox_1:AddSlider("Spam_tails_monitor_wait_time", {
	Text = "Spam tails monitor wait time",
	Default = Spam_tails_monitor_wait_time,
	Min = 0.05,
	Max = 1,
	Step = 0.05,
	Compact = true,
	Callback = function(V)
		Spam_tails_monitor_wait_time = V
	end
})
MainTab_DependencyBox_1:SetupDependencies({
	{
		Toggles.Spam_tails_monitor,
		true
	}
})
MainTab_GroupBox_2:AddDivider("Evil sonic")

local Spam_evil_sonic_hit_wait_time = 0
local Spam_evil_sonic_hit = false
MainTab_GroupBox_2:AddToggle("Spam_evil_sonic_hit", {
	Text = "Spam evil sonic hit",
	Default = false,
	Callback = function(V)
		Spam_evil_sonic_hit = V
		while Spam_evil_sonic_hit do
			if not Spam_evil_sonic_hit then return end
			abilities:FireServer(
				"sunkympegAttack"
			)
			task.wait(Spam_evil_sonic_hit_wait_time)
		end
	end,
	Risky = false,
	Disabled = false,
	Visible = true
})
local MainTab_DependencyBox_2 = MainTab_GroupBox_2:AddDependencyBox()
MainTab_DependencyBox_2:AddSlider("Spam_evil_sonic_hit_wait_time", {
	Text = "Spam evil sonic hit wait time",
	Default = Spam_evil_sonic_hit_wait_time,
	Min = 0,
	Max = 1,
	Step = 0.05,
	Compact = true,
	Callback = function(V)
		Spam_evil_sonic_hit_wait_time = V
	end
})
MainTab_DependencyBox_2:SetupDependencies({
	{
		Toggles.Spam_evil_sonic_hit,
		true
	}
})

local SelectedPlayerToSpam1 = "nil"
local SelectPlayerToSpam1_Dropdown = MainTab_GroupBox_2:AddDropdown("SelectedPlayerToSpam1", {
    Text = "Select target",
    Values = {"No players!"},
    Default = 1,
    Multi = false,
	Callback = function(V)
		SelectedPlayerToSpam1 = V
	end
})
task.spawn(function()
	while true do
		local NewTable = {}
		for _, Player in pairs(players:GetChildren()) do
			if Player ~= nil then
				table.insert(NewTable, Player.Name)
			end
		end
		SelectPlayerToSpam1_Dropdown:SetValues(NewTable)
		task.wait(0.1)
	end
end)

local Spam_evil_sonic_tp_effect_wait_time = 0
local Spam_evil_sonic_tp_effect = false
MainTab_GroupBox_2:AddToggle("Spam_evil_sonic_tp_effect", {
	Text = "Spam evil sonic tp effect",
	Default = false,
	Callback = function(V)
		Toggles.Spam_evil_sonic_tp_effect = V
		while Toggles.Spam_evil_sonic_tp_effect do
			if not Toggles.Spam_evil_sonic_tp_effect then return end
			if players:FindFirstChild(SelectedPlayerToSpam1) then
				abilities:FireServer(
					"occasionallySunk",
					players[SelectedPlayerToSpam1]
				)
			end
			task.wait(Spam_evil_sonic_tp_effect_wait_time)
		end
	end,
	Risky = false,
	Disabled = false,
	Visible = true
})
local MainTab_DependencyBox_3 = MainTab_GroupBox_2:AddDependencyBox()
MainTab_DependencyBox_3:AddSlider("Spam_evil_sonic_tp_effect_wait_time", {
	Text = "Spam evil sonic tp effect wait time",
	Default = Spam_evil_sonic_tp_effect_wait_time,
	Min = 0,
	Max = 1,
	Step = 0.05,
	Compact = false,
	Callback = function(V)
		Spam_evil_sonic_tp_effect_wait_time = V
	end
})
MainTab_DependencyBox_3:SetupDependencies({
	{
		Toggles.Spam_evil_sonic_tp_effect,
		true
	}
})

--[[
local Event = game:GetService("ReplicatedStorage").remotes.abilities
Event:FireServer(
    "occasionallySunk",
    workspace.players.sunky
)]]
