local Library = nil
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/addons/SaveManager.lua"))()
local ThemeManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/addons/ThemeManager.lua"))()
local FilePath = "Obsidian/Obsidian.luau"
if isfile(FilePath) then
	local Lib = loadstring(readfile(FilePath))()
	if Lib:GetVersion() == "Mod_1.0.3" then
		Library = Lib
	else
		writefile(FilePath, game:HttpGet("https://raw.githubusercontent.com/Zynkore/Librarys/refs/heads/main/ObsidianMod.luau"))
		Library = loadstring(readfile(FilePath))()
	end
else
	writefile(FilePath, game:HttpGet("https://raw.githubusercontent.com/Zynkore/Librarys/refs/heads/main/ObsidianMod.luau"))
	Library = loadstring(readfile(FilePath))()
end
if Library ~= nil then
	Library:Notify("Loading hub...", 4)
	local Window = Library:CreateWindow({
		Title = "Zynkore Hub",
		Footer = "version: 1.0.0 | Lib version: " .. tostring(Library:GetVersion()) .. " | Game name: Sunky.MPEG: The Evil",
		NotifySide = "Right",
		AlwaysOnTop = true
	})
	local Toggles = Library.Toggles

	local Workspace = game:GetService("Workspace")
	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")

	local CurrentCamera = Workspace.CurrentCamera
	local spawned = Workspace:WaitForChild("spawned")
	local players = Workspace:WaitForChild("players")
	local LocalPlayer = Players.LocalPlayer
	local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	LocalPlayer.CharacterAdded:Connect(function(Char)
		Character = Char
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
			"Tails",
			"Knucles",
			"Robotnik",
			"Amy",
			"Crem",
			"Silly",
			"Sonic",
			Library:DropdownDivider("Evils"),
			"Evil sonic",
			"Evil tails",
			"And",
			"funX"
		},
		Default = "Tails",
		Multi = false,
		Callback = function(V)
			if V == "Tails" then
				SelectedCharacter = "tlels"
			elseif V == "Knucles" then
				SelectedCharacter = "knicknacks"
			elseif V == "Robotnik" then
				SelectedCharacter = "robotnik"
			elseif V == "Amy" then
				SelectedCharacter = "eemie"
			elseif V == "Crem" then
				SelectedCharacter = "crem"
			elseif V == "Silly" then
				SelectedCharacter = "silly"
			elseif V == "Sonic" then
				SelectedCharacter = "sunky"
			elseif V == "Evil sonic" then
				SelectedCharacter = "sunky.mpeg"
			elseif V == "Evil tails" then
				SelectedCharacter = "tlelsMerchandise"
			elseif V == "And" then
				SelectedCharacter = "and"
			elseif V == "funX" then
				SelectedCharacter = "funX"
			else
				SelectedCharacter = "tlels"
			end
			SelectedCharacterLabel:SetText("Selected character: " .. tostring(SelectedCharacter))
		end
	})
	SelectedCharacterLabel = MainTab_GroupBox_1:AddLabel("Selected character: " .. tostring(SelectedCharacter), true)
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
	local MainTab_TabBox_1 = MainTab:AddTabbox({
		Side = "Right",
		Name = "Abilities"
	})
	local MainTab_TabBox_Tab_1 = MainTab_TabBox_1:AddTab("Options", "boxes")
	local Notifys = {
		Spam_tails_monitor = false,
		Spam_amy_slam = {
			Normal = false,
			Team = false,
			Name = false
		},
		Spam_evil_sonic_hit = false
	}
	local Spam_tails_monitor_wait_time = 0.25
	local Spam_tails_monitor = false
	MainTab_TabBox_Tab_1:AddToggle("Spam_tails_monitor", {
		Text = "Spam tails monitor",
		Default = false,
		Callback = function(V)
			Spam_tails_monitor = V
			if not V then Notifys.Spam_tails_monitor = false end
			while Spam_tails_monitor do
				if not Spam_tails_monitor then return end
				if Notifys.Spam_tails_monitor == false then
					if Character then
						if Character.Parent ~= players then
							Notifys.Spam_tails_monitor = true
							Library:Notify("Join game first!", 4)
						end
					end
				elseif Notifys.Spam_tails_monitor == true then
					if Character then
						if Character.Parent == players then
							Notifys.Spam_tails_monitor = false
						end
					end
				end
				if Character ~= nil and Character.Parent == players then
					local Camera = workspace.CurrentCamera
					local Origin = Camera.CFrame.Position
					local Direction
					if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
						Direction = Camera.CFrame.LookVector * 100
					else
						Direction = LocalPlayer:GetMouse().Hit.Position - Origin
					end
					local Params = RaycastParams.new()
					Params.FilterType = Enum.RaycastFilterType.Exclude
					Params.FilterDescendantsInstances = {
						Character,
						players,
						spawned
					}
					local Result = workspace:Raycast(Origin, Direction, Params)
					local Position = Result and Result.Position or (Origin + Direction)
					abilities:FireServer("tlelsMonitorThrow", Position)
				end
				task.wait(Spam_tails_monitor_wait_time)
			end
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	}):AddKeyPicker("Spam_tails_monitor_keybind", {
		Text = "Press any key",
		Default = "F",
		SyncToggleState = true,
		NoUi = true,
		ChangedCallback = function(Key)
			Library:Notify("Key changed!\nNew key: " .. tostring(Key), 4)
		end
	})
	local Spam_amy_slam_wait_time = 0
	local Spam_amy_slam = false
	MainTab_TabBox_Tab_1:AddToggle("Spam_amy_slam", {
		Text = "Spam amy slam",
		Default = false,
		Callback = function(V)
			Spam_amy_slam = V
			if not V then
				Notifys.Spam_amy_slam.Normal = false
				Notifys.Spam_amy_slam.Team = false
				Notifys.Spam_amy_slam.Name = false
			end
			while Spam_amy_slam do
				if not Spam_amy_slam then return end
				if Notifys.Spam_amy_slam.Normal == false then
					if Character then
						if Character.Parent ~= players then
							Notifys.Spam_amy_slam.Normal = true
							Library:Notify("Join game first! (Spam amy slam)", 4)
							task.wait(Spam_amy_slam_wait_time)
							break
						end
					end
				elseif Notifys.Spam_amy_slam.Normal == true then
					if Character then
						if Character.Parent == players then
							Notifys.Spam_amy_slam.Normal = false
						end
					end
				end
				if Character:GetAttribute("team") == "survivor" then
					if Character.Name == "eemie" then
						Notifys.Spam_amy_slam.Name = false
						abilities:FireServer("eemieHammerSlam")
					else
						if Notifys.Spam_amy_slam.Name == false then
							Notifys.Spam_amy_slam.Name = true
							Library:Notify('Please select the character "Amy" (eemie).', 4)
							task.wait(Spam_amy_slam_wait_time)
							break
						end
					end
					if Notifys.Spam_amy_slam.Team == true then
						Notifys.Spam_amy_slam.Team = false
					end
				else
					if Notifys.Spam_amy_slam.Team == false then
						Notifys.Spam_amy_slam.Team = true
						Library:Notify("Enable this in the survivors team. (Spam amy slam)", 4)
						task.wait(Spam_amy_slam_wait_time)
						break
					end
				end
				task.wait(Spam_amy_slam_wait_time)
			end
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	}):AddKeyPicker("Spam_amy_slam_keybind", {
		Text = "Press any key",
		Default = "G",
		SyncToggleState = true,
		NoUi = true,
		ChangedCallback = function(Key)
			Library:Notify("Key changed!\nNew key: " .. tostring(Key), 4)
		end
	})
	local Spam_knucles_Uppercut_wait_time = 0
	local Spam_knucles_Uppercut = false
	MainTab_TabBox_Tab_1:AddToggle("Spam_knucles_Uppercut", {
		Text = "Spam knucles Uppercut",
		Default = false,
		Callback = function(V)
			Spam_knucles_Uppercut = V
			while Spam_knucles_Uppercut do
				if not Spam_knucles_Uppercut then return end
				if Character and Character.Parent == players then
					abilities:FireServer(
						"knicknacksUppercut"
					)
				end
				task.wait(Spam_knucles_Uppercut_wait_time)
			end
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	}):AddKeyPicker("Spam_knucles_Uppercut_keybind", {
		Text = "Press any key",
		Default = "E",
		SyncToggleState = true,
		NoUi = true,
		ChangedCallback = function(Key)
			Library:Notify("Key changed!\nNew key: " .. tostring(Key), 4)
		end
	})
	MainTab_TabBox_Tab_1:AddDivider("Evil sonic")

	local Spam_evil_sonic_hit_wait_time = 0
	local Spam_evil_sonic_hit = false
	MainTab_TabBox_Tab_1:AddToggle("Spam_evil_sonic_hit", {
		Text = "Spam evil sonic hit",
		Default = false,
		Callback = function(V)
			Spam_evil_sonic_hit = V
			if not V then Notifys.Spam_evil_sonic_hit = false end
			while Spam_evil_sonic_hit do
				if not Spam_evil_sonic_hit then return end
				if Notifys.Spam_evil_sonic_hit == false then
					if Character then
						if Character.Parent ~= players then
							Notifys.Spam_evil_sonic_hit = true
							Library:Notify("Join game first!", 4)
							task.wait()
							break
						end
					end
				elseif Notifys.Spam_evil_sonic_hit == true then
					if Character then
						if Character.Parent == players then
							Notifys.Spam_evil_sonic_hit = false
						end
					end
				end
				if Character:GetAttribute("team") == "killer" then
					abilities:FireServer(
						"sunkympegAttack"
					)
				end
				task.wait(Spam_evil_sonic_hit_wait_time)
			end
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	}):AddKeyPicker("Spam_evil_sonic_hit_keybind", {
		Text = "Press any key",
		Default = "Q",
		SyncToggleState = true,
		NoUi = true,
		ChangedCallback = function(Key)
			Library:Notify("Key changed!\nNew key: " .. tostring(Key), 4)
		end
	})
	local PlayersToSpam1 = {
		PlayerList = {},
		PlayerInstanceList = {}
	}
	local SelectedPlayersToSpam1 = nil
	local SelectPlayerToSpam1_Dropdown = MainTab_TabBox_Tab_1:AddDropdown("SelectedPlayerToSpam1", {
		Text = "Select target",
		Values = {},
		Default = 1,
		Multi = false,
		Callback = function(V)
			if typeof(V) == "table" then
				local Instances = {}
				for _, Name in ipairs(V) do
					local Char = PlayersToSpam1.PlayerInstanceList[Name]
					if Char then
						table.insert(Instances, Char)
					end
				end
				SelectedPlayersToSpam1 = Instances
			else
				SelectedPlayersToSpam1 = PlayersToSpam1.PlayerInstanceList[V]
			end
		end
	})
	task.spawn(function()
		while true do
			local NewTable = {}
			PlayersToSpam1.PlayerList = {}
			PlayersToSpam1.PlayerInstanceList = {}
			if Character and Character.Parent == players then
				local Counts = {}
				table.insert(NewTable, Library:DropdownDivider("Survivors"))
				for _, Char in ipairs(players:GetChildren()) do
					if Char:GetAttribute("team") == "survivor" then
						local Count = (Counts[Char.Name] or 0) + 1
						Counts[Char.Name] = Count
						local Key = Char.Name .. (Count > 1 and (" (" .. (Count - 1) .. ")") or "")
						PlayersToSpam1.PlayerInstanceList[Key] = Char
						table.insert(PlayersToSpam1.PlayerList, Key)
						table.insert(NewTable, Key)
					end
				end
				table.insert(NewTable, Library:DropdownDivider("Killers"))
				for _, Char in ipairs(players:GetChildren()) do
					if Char:GetAttribute("team") == "killer" then
						local Count = (Counts[Char.Name] or 0) + 1
						Counts[Char.Name] = Count
						local Key = Char.Name .. (Count > 1 and (" (" .. (Count - 1) .. ")") or "")
						PlayersToSpam1.PlayerInstanceList[Key] = Char
						table.insert(PlayersToSpam1.PlayerList, Key)
						table.insert(NewTable, Key)
					end
				end
			elseif Character then
				table.insert(NewTable, Library:DropdownDivider("Join game first"))
			end
			SelectPlayerToSpam1_Dropdown:SetValues(NewTable)
			task.wait(0.1)
		end
	end)
	local Spam_evil_sonic_tp_effect_multi = false
	local Spam_evil_sonic_tp_effect_wait_time = 0.1
	local Spam_evil_sonic_tp_effect = false
	MainTab_TabBox_Tab_1:AddToggle("Spam_evil_sonic_tp_effect", {
		Text = "Spam evil sonic tp effect",
		Default = false,
		Callback = function(V)
			Spam_evil_sonic_tp_effect = V
			while Spam_evil_sonic_tp_effect do
				if not Spam_evil_sonic_tp_effect then return end
				if Spam_evil_sonic_tp_effect_multi and typeof(SelectedPlayersToSpam1) == "table" then
					for _, plr in ipairs(SelectedPlayersToSpam1) do
						if typeof(plr) == "Instance" and plr.Parent == players then
							abilities:FireServer(
								"occasionallySunk",
								plr
							)
						end
					end
				else
					local Player = SelectedPlayersToSpam1
					if typeof(Player) == "Instance" and Player.Parent == players then
						abilities:FireServer(
							"occasionallySunk",
							Player
						)
					end
				end
				task.wait(Spam_evil_sonic_tp_effect_wait_time)
			end
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	})
	MainTab_TabBox_Tab_1:AddButton({
		Text = "Apply tp effect to target",
		Func = function(V)
			if Spam_evil_sonic_tp_effect_multi and typeof(SelectedPlayersToSpam1) == "table" then
				for _, plr in ipairs(SelectedPlayersToSpam1) do
					if typeof(plr) == "Instance" and plr.Parent == players then
						abilities:FireServer(
							"occasionallySunk",
							plr
						)
					end
				end
			else
				local Player = SelectedPlayersToSpam1
				if typeof(Player) == "Instance" and Player.Parent == players then
					abilities:FireServer(
						"occasionallySunk",
						Player
					)
				end
			end
		end
	})
	MainTab_TabBox_Tab_1:AddButton({
		Text = "Delete selected target",
		Func = function()
			if Spam_evil_sonic_tp_effect_multi and typeof(SelectedPlayersToSpam1) == "table" then
				for _, plr in ipairs(SelectedPlayersToSpam1) do
					if typeof(plr) == "Instance" and plr.Parent == players then
						local Count = 0
						repeat
							abilities:FireServer(
								"occasionallySunk",
								plr
							)
							Count += 1
						until Count > 14
					end
				end
			else
				local Player = SelectedPlayersToSpam1
				if typeof(Player) == "Instance" and Player.Parent == players then
					local Count = 0
					repeat
						abilities:FireServer(
							"occasionallySunk",
							Player
						)
						Count += 1
					until Count > 14
				end
			end
		end,
		Icon = "warning"
	})
	local MainTab_TabBox_Tab_2 = MainTab_TabBox_1:AddTab("Settings", "settings")
	MainTab_TabBox_Tab_2:AddDivider("Tails")
	MainTab_TabBox_Tab_2:AddSlider("Spam_tails_monitor_wait_time", {
		Text = "Spam tails monitor wait time",
		Default = Spam_tails_monitor_wait_time,
		Min = 0.05,
		Max = 1,
		Step = 0.05,
		Compact = false,
		Callback = function(V)
			Spam_tails_monitor_wait_time = V
		end
	})
	MainTab_TabBox_Tab_2:AddDivider("Others")
	MainTab_TabBox_Tab_2:AddSlider("Spam_amy_slam_wait_time", {
		Text = "Spam amy slam wait time",
		Default = Spam_amy_slam_wait_time,
		Min = 0,
		Max = 1,
		Step = 0.05,
		Compact = false,
		Callback = function(V)
			Spam_amy_slam_wait_time = V
		end
	})
	MainTab_TabBox_Tab_2:AddSlider("Spam_knucles_Uppercut_wait_time", {
		Text = "Spam knucles Uppercut wait time",
		Default = Spam_knucles_Uppercut_wait_time,
		Min = 0,
		Max = 1,
		Step = 0.05,
		Compact = false,
		Callback = function(V)
			Spam_knucles_Uppercut_wait_time = V
		end
	})
	MainTab_TabBox_Tab_2:AddDivider("Evils")
	MainTab_TabBox_Tab_2:AddSlider("Spam_evil_sonic_hit_wait_time", {
		Text = "Spam evil sonic hit wait time",
		Default = Spam_evil_sonic_hit_wait_time,
		Min = 0,
		Max = 1,
		Step = 0.05,
		Compact = false,
		Callback = function(V)
			Spam_evil_sonic_hit_wait_time = V
		end
	})
	MainTab_TabBox_Tab_2:AddSlider("Spam_evil_sonic_tp_effect_wait_time", {
		Text = "Spam evil sonic tp effect wait time",
		Default = Spam_evil_sonic_tp_effect_wait_time,
		Min = 0.1,
		Max = 1,
		Step = 0.05,
		Compact = false,
		Callback = function(V)
			Spam_evil_sonic_tp_effect_wait_time = V
		end
	})
	MainTab_TabBox_Tab_2:AddToggle("Spam_evil_sonic_tp_effect_multi", {
		Text = "Multi target",
		Default = false,
		Callback = function(V)
			Spam_evil_sonic_tp_effect_multi = V
			SelectPlayerToSpam1_Dropdown:SetMulti(V)
			if not V then
				SelectedPlayersToSpam1 = nil
			end
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	})
	local EspTab = Window:AddTab("Esp", "eye")
	local EspTab_GroupBox_1 = EspTab:AddGroupbox({
		Side = "Left",
		Name = "Esp config",
		IconName = "boxes",
		Visible = true,
		Collapsed = false,
		DisableCollapsing = false
	})
	EspTab_GroupBox_1:AddLabel("Not finished.", true)
	local Esp_enabled = false
	local Esp_enabled_Toggle = EspTab_GroupBox_1:AddToggle("EspTab_GroupBox_1_Enable_esp", {
		Text = "Enable esp",
		Default = false,
		Callback = function(V)
			Esp_enabled = V
		end,
		Risky = false,
		Disabled = false,
		DisabledToolTip = "You do not have access to the Drawing.new API.",
		Visible = true
	})
	Esp_enabled_Toggle:AddKeyPicker("EspTab_GroupBox_1_Enable_esp_keybind", {
		Text = "Press any key",
		Default = "F",
		SyncToggleState = true,
		NoUi = true,
		ChangedCallback = function(Key)
			Library:Notify("Key changed!\nNew key: " .. tostring(Key), 4)
		end
	})
	local Esps = {
		Killer = true,
		Survivor = true,
		Box = {
			Enabled = true,
			Inst = {
				Killer = {},
				Survivor = {}
			}
		},
		Lines = {
			Enabled = true,
			Inst = {
				Killer = {},
				Survivor = {}
			}
		},
		Colors = {
			Killer = {
				Box = Color3.fromRGB(255, 0, 0),
				Line = Color3.fromRGB(255, 255, 255)
			},
			Survivor = {
				Box = Color3.fromRGB(0, 255, 0),
				Line = Color3.fromRGB(255, 255, 255)
			}
		}
	}
	task.spawn(function()
		function Clear(Killers, Survivors, Lines, Box)
			if Killers and Box then
				for plr, BoxEsp in pairs(Esps.Box.Inst.Killer) do
					if BoxEsp ~= nil then
						BoxEsp:Destroy()
						Esps.Box.Inst.Killer[plr] = nil
					end
				end
			end
			if Killers and Lines then
				for plr, LineEsp in pairs(Esps.Lines.Inst.Killer) do
					if LineEsp ~= nil then
						LineEsp:Destroy()
						Esps.Lines.Inst.Killer[plr] = nil
					end
				end
			end
			if Survivors and Box then
				for plr, BoxEsp in pairs(Esps.Box.Inst.Survivor) do
					if BoxEsp ~= nil then
						BoxEsp:Destroy()
						Esps.Box.Inst.Survivor[plr] = nil
					end
				end
			end
			if Survivors and Lines then
				for plr, LineEsp in pairs(Esps.Lines.Inst.Survivor) do
					if LineEsp ~= nil then
						LineEsp:Destroy()
						Esps.Lines.Inst.Survivor[plr] = nil
					end
				end
			end
		end
		if Drawing and Drawing.new then
			RunService.PreRender:Connect(function()
				if Esp_enabled then
					if Character ~= nil then
						for _, Player in pairs(players:GetChildren()) do
							if Esps.Survivor then
								if Player:GetAttribute("team") == "survivor" then
									if Esps.Box.Enabled then
										local Pref = "Player_"
										local plr = Players:GetPlayerFromCharacter(Player)
										if plr then
											if not Esps.Box.Inst.Survivor[Pref .. plr.Name] then
												local Draw = Drawing.new("Square")
												Draw.Thickness = 2
												Draw.Color = Esps.Colors.Survivor.Box
												Esps.Box.Inst.Survivor[Pref .. plr.Name] = Draw
											end
											local p, w = CurrentCamera:WorldToViewportPoint(Player:GetPivot().Position)
											local Draw = Esps.Box.Inst.Survivor[Pref .. plr.Name]
											Draw.Position = Vector2.new(p.X, p.Y)
											Draw.Size = Vector2.new(25, 25)
											Draw.Visible = w
										end
									else
										Clear(false, true, false, true)
									end
								end
							else
								Clear(false, true, true, true)
							end
						end
						for _, plr in pairs(Players:GetChildren()) do
							if plr.Character == nil then
								local Pref = "Player_"
								if Esps.Box.Inst.Survivor[Pref .. plr.Name] then
									Esps.Box.Inst.Survivor[Pref .. plr.Name]:Destroy()
								end
							end
						end
					else
						Clear(true, true, true, true)
					end
				else
					Clear(true, true, true, true)
				end
			end)
		else
			Esp_enabled_Toggle:SetDisabled(true)
		end
	end)
	local UiSettingsTab = Window:AddTab("Ui Settings", "settings")
	SaveManager:SetLibrary(Library)
	SaveManager:SetFolder("Zynkore Hub/Sunky.MPEG The Evil")
	SaveManager:BuildConfigSection(UiSettingsTab)
	SaveManager:LoadAutoloadConfig()
	
	ThemeManager:SetLibrary(Library)
	ThemeManager:SetFolder("Zynkore Hub/Sunky.MPEG The Evil")
	ThemeManager:ApplyToTab(UiSettingsTab)
	ThemeManager:LoadDefault()
	Library:Notify("Hub loaded!", 4)
else
	warn("Library not found!")
end
