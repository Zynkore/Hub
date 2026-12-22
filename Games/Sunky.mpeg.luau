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
	Text = "Normal characters",
	Values = {
		"tlels (Tails)",
		"knicknacks (Knucles)",
		"robotnik",
		"sunky (Sonic)"
	},
	Default = "tlels (Tails)",
	Multi = false,
	Callback = function(V)
		if V == "tlels (Tails)" then
			SelectedCharacter = "tlels"
		elseif V == "knicknacks (Knucles)" then
			SelectedCharacter = "knicknacks"
		elseif V == "robotnik" then
			SelectedCharacter = "robotnik"
		elseif V == "sunky (Sonic)" then
			SelectedCharacter = "sunky"
		else
			SelectedCharacter = "tlels"
		end
		SelectedCharacterLabel:SetText("Selected character: " .. tostring(SelectedCharacter))
	end
})
MainTab_GroupBox_1:AddDropdown("MainTab_GroupBox_1_SelectedCharacter_Evil", {
	Text = "Evil characters",
	Values = {
		"Sunky.mpeg (Super sonic) Off",
		"sunky.mpeg (Evil sonic)",
		"tlelsMerchandise (Evil tails)",
		"and",
		"funX"
	},
	Default = "sunky.mpeg (Evil sonic)",
	Multi = false,
	Callback = function(V)
		if V == "Sunky.mpeg (Super sonic)" then
			SelectedCharacter = "Sunky.mpeg"
		elseif V == "sunky.mpeg (Evil sonic)" then
			SelectedCharacter = "sunky.mpeg"
		elseif V == "tlelsMerchandise (Evil tails)" then
			SelectedCharacter = "tlelsMerchandise"
		elseif V == "and" then
			SelectedCharacter = "and"
		elseif V == "funX" then
			SelectedCharacter = "funX"
		else
			SelectedCharacter = "sunky.mpeg"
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
			-- Ai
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
			-- end ai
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
