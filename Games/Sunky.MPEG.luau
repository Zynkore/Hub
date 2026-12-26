local Library = nil
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/addons/SaveManager.lua"))()
local ThemeManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/addons/ThemeManager.lua"))()
local DrawModule = loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Librarys/refs/heads/main/Drawing.luau"))()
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
	local Dropdowns = Library.Options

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
	local SelectedCharacterLabel
	local SelectedCharacter = "tlels"
	MainTab_GroupBox_1:AddInput("MainTab_GroupBox_1_Custom_character", {
		Text = "Custom character (Enter name)",
		Numeric = false,
		Finished = true,
		ClearTextOnFocus = false,
		PlaceHolder = "superSunky only in specific mode",
		AllowEmpty = false,
		EmptyReset = "superSunky",
		Callback = function(V)
			SelectedCharacter = V
			SelectedCharacterLabel:SetText("Selected character: " .. tostring(SelectedCharacter))
		end
	})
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
			"Shadow",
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
			elseif V == "Shadow" then
				SelectedCharacter = "shidow"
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
	if LocalPlayer.Name == "ufurueueu_0" then
		Library:Notify("Hello, " .. LocalPlayer.DisplayName .. " (" .. LocalPlayer.Name .. ")\nI'am basho879", 8)
	end
	local MainTab_TabBox_1 = MainTab:AddTabbox({
		Side = "Right",
		Name = "Abilities"
	})
	local MainTab_TabBox_Tab_1 = MainTab_TabBox_1:AddTab("Abilities", "boxes")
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
		Default = "R",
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
	local DrawingAv = (Drawing and Drawing.new or false)
	local EspTab = Window:AddTab("Esp", "eye")
	local EspTab_GroupBox_1 = EspTab:AddGroupbox({
		Side = "Left",
		Name = "General",
		IconName = "boxes",
		Visible = true,
		Collapsed = false,
		DisableCollapsing = false
	})
	EspTab_GroupBox_1:AddLabel("Not finished.\nDrawing method not implemented.", true)
	local Esp_method = "Highlight"
	local Esp_method_Dropdown = EspTab_GroupBox_1:AddDropdown("EspTab_GroupBox_1_Esp_method", {
		Text = "Esp method",
		Values = (DrawingAv and {
			"Highlight",
			"Drawing"
		} or {
			"Highlight"
		}),
		Default = "Highlight",
		Multi = false,
		Callback = function(V)
			Esp_method = V
		end
	})
	local Esp_enabled = false
	local Esp_enabled_Toggle = EspTab_GroupBox_1:AddToggle("EspTab_GroupBox_1_Enable_esp", {
		Text = "Enable esp",
		Default = Esp_enabled,
		Callback = function(V)
			Esp_enabled = V
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	})
	Esp_enabled_Toggle:AddKeyPicker("EspTab_GroupBox_1_Enable_esp_keybind", {
		Text = "Press any key",
		Default = "C",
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
			Enabled = false,
			Inst = {
				Killer = {},
				Survivor = {}
			}
		},
		Lines = {
			Inst = {
				Killer = {},
				Survivor = {}
			}
		},
		Colors = {
			Killer = {
				Highlight = {
					FillColor = Color3.fromRGB(255, 0, 0),
					OutlineColor = Color3.fromRGB(230, 0, 0),
					FillTransparency = 0.442,
					OutlineTransparency = 0.1,
					Line = {
						Enabled = true,
						Position = "Bottom",
						Color = Color3.fromRGB(230, 0, 0)
					}
				},
				Drawing = {
					Box = Color3.fromRGB(255, 0, 0),
					Line = {
						Enabled = false,
						Position = "Bottom",
						Color = Color3.fromRGB(255, 255, 255)
					}
				}
			},
			Survivor = {
				Highlight = {
					FillColor = Color3.fromRGB(0, 255, 0),
					OutlineColor = Color3.fromRGB(0, 230, 0),
					FillTransparency = 0.442,
					OutlineTransparency = 0.1,
					Line = {
						Enabled = true,
						Position = "Bottom",
						Color = Color3.fromRGB(0, 230, 0)
					}
				},
				Drawing = {
					Box = Color3.fromRGB(0, 255, 0),
					Line = {
						Enabled = false,
						Position = "Bottom",
						Color = Color3.fromRGB(255, 255, 255)
					}
				}
			}
		}
	}
	task.spawn(function()
		RunService.PreRender:Connect(function()
			if Esp_enabled then
				if Esp_method == "Highlight" then
					if Esps.Killer == true then
						for _, player in pairs(players:GetChildren()) do
							if player ~= nil then
								if player:GetAttribute("team") == "killer" then
									if not player:FindFirstChild("Esp_killer") then
										local hl = Instance.new("Highlight")
										hl.Name = "Esp_killer"
										hl.FillColor = Esps.Colors.Killer.Highlight.FillColor
										hl.OutlineColor = Esps.Colors.Killer.Highlight.OutlineColor
										hl.FillTransparency = Esps.Colors.Killer.Highlight.FillTransparency
										hl.OutlineTransparency = Esps.Colors.Killer.Highlight.OutlineTransparency
										hl.Parent = player
									else
										local hl = player.Esp_killer
										hl.FillColor = Esps.Colors.Killer.Highlight.FillColor
										hl.OutlineColor = Esps.Colors.Killer.Highlight.OutlineColor
										hl.FillTransparency = Esps.Colors.Killer.Highlight.FillTransparency
										hl.OutlineTransparency = Esps.Colors.Killer.Highlight.OutlineTransparency
									end
								end
							end
						end
					else
						for _, player in pairs(players:GetChildren()) do
							if player ~= nil then
								if player:GetAttribute("team") == "killer" then
									if player:FindFirstChild("Esp_killer") then
										player.Esp_killer:Destroy()
									end
								end
							end
						end
					end
					if Esps.Survivor == true then
						for _, player in pairs(players:GetChildren()) do
							if player ~= nil then
								if player:GetAttribute("team") == "survivor" then
									if not player:FindFirstChild("Esp_survivor") then
										local hl = Instance.new("Highlight")
										hl.Name = "Esp_survivor"
										hl.FillColor = Esps.Colors.Survivor.Highlight.FillColor
										hl.OutlineColor = Esps.Colors.Survivor.Highlight.OutlineColor
										hl.FillTransparency = Esps.Colors.Survivor.Highlight.FillTransparency
										hl.OutlineTransparency = Esps.Colors.Survivor.Highlight.OutlineTransparency
										hl.Parent = player
									else
										local hl = player.Esp_survivor
										hl.FillColor = Esps.Colors.Survivor.Highlight.FillColor
										hl.OutlineColor = Esps.Colors.Survivor.Highlight.OutlineColor
										hl.FillTransparency = Esps.Colors.Survivor.Highlight.FillTransparency
										hl.OutlineTransparency = Esps.Colors.Survivor.Highlight.OutlineTransparency
									end
								end
							end
						end
					else
						for _, player in pairs(players:GetChildren()) do
							if player ~= nil then
								if player:GetAttribute("team") == "survivor" then
									if player:FindFirstChild("Esp_survivor") then
										player.Esp_survivor:Destroy()
									end
								end
							end
						end
					end
					for name, line in pairs(Esps.Lines.Inst.Killer) do
						local plr = Players:FindFirstChild(name)
						local char = plr and plr.Character
						local hum = char and char:FindFirstChildOfClass("Humanoid")
						if not char or not hum or hum.Health <= 0 or not char:FindFirstChild("HumanoidRootPart") then
							line:Destroy()
							Esps.Lines.Inst.Killer[name] = nil
						end
					end
					if Esps.Colors.Killer.Highlight.Line.Enabled == true then
						for _, player in pairs(players:GetChildren()) do
							if player then
								if player:GetAttribute("team") == "killer" then
									local plr = Players:GetPlayerFromCharacter(player)
									if plr then
										local root = player:FindFirstChild("HumanoidRootPart")
										local hum = player:FindFirstChildOfClass("Humanoid")
										if root and hum and hum.Health > 0 then
											local Position, OnScreen = CurrentCamera:WorldToViewportPoint(root.Position)
											local YPos = CurrentCamera.ViewportSize.Y / 1.1
											if Esps.Colors.Killer.Highlight.Line.Position == "Top" then
												YPos = 1
											elseif Esps.Colors.Killer.Highlight.Line.Position == "Center" then
												YPos = CurrentCamera.ViewportSize.Y / 2
											elseif Esps.Colors.Killer.Highlight.Line.Position == "Bottom" then
												YPos = CurrentCamera.ViewportSize.Y / 1.1
											end
											if not Esps.Lines.Inst.Killer[plr.Name] then
												local Line = DrawModule.new("Line")
												Line.From = Vector2.new(CurrentCamera.ViewportSize.X / 2, YPos)
												Line.To = Vector2.new(Position.X, Position.Y)
												Line.Visible = OnScreen
												Line.Color = Esps.Colors.Killer.Highlight.Line.Color
												Esps.Lines.Inst.Killer[plr.Name] = Line
											else
												local Line = Esps.Lines.Inst.Killer[plr.Name]
												Line.From = Vector2.new(CurrentCamera.ViewportSize.X / 2, YPos)
												Line.To = Vector2.new(Position.X, Position.Y)
												Line.Visible = OnScreen
												Line.Color = Esps.Colors.Killer.Highlight.Line.Color
											end
										else
											if player:FindFirstChild("Esp_killer") then
												player.Esp_killer:Destroy()
											end
											if Esps.Lines.Inst.Killer[plr.Name] then
												Esps.Lines.Inst.Killer[plr.Name]:Destroy()
												Esps.Lines.Inst.Killer[plr.Name] = nil
											end
										end
									end
								end
							end
						end
					else
						for name, line in pairs(Esps.Lines.Inst.Killer) do
							line:Destroy()
							Esps.Lines.Inst.Killer[name] = nil
						end
					end
					for name, line in pairs(Esps.Lines.Inst.Survivor) do
						local plr = Players:FindFirstChild(name)
						local char = plr and plr.Character
						local hum = char and char:FindFirstChildOfClass("Humanoid")
						if not char or not hum or hum.Health <= 0 or not char:FindFirstChild("HumanoidRootPart") then
							line:Destroy()
							Esps.Lines.Inst.Survivor[name] = nil
						end
					end
					if Esps.Colors.Survivor.Highlight.Line.Enabled == true then
						for _, player in pairs(players:GetChildren()) do
							if player then
								if player:GetAttribute("team") == "survivor" then
									local plr = Players:GetPlayerFromCharacter(player)
									if plr ~= nil then
										local root = player:FindFirstChild("HumanoidRootPart")
										local hum = player:FindFirstChildOfClass("Humanoid")
										if root and hum and hum.Health > 0 then
											local Position, OnScreen = CurrentCamera:WorldToViewportPoint(root.Position)
											local YPos = CurrentCamera.ViewportSize.Y / 1.1
											if Esps.Colors.Survivor.Highlight.Line.Position == "Top" then
												YPos = 1
											elseif Esps.Colors.Survivor.Highlight.Line.Position == "Center" then
												YPos = CurrentCamera.ViewportSize.Y / 2
											elseif Esps.Colors.Survivor.Highlight.Line.Position == "Bottom" then
												YPos = CurrentCamera.ViewportSize.Y / 1.1
											end
											if not Esps.Lines.Inst.Survivor[plr.Name] then
												local Line = Drawing.new("Line")
												Line.From = Vector2.new(CurrentCamera.ViewportSize.X / 2, YPos)
												Line.To = Vector2.new(Position.X, Position.Y)
												Line.Visible = OnScreen
												Line.Color = Esps.Colors.Survivor.Highlight.Line.Color
												Esps.Lines.Inst.Survivor[plr.Name] = Line
											else
												local Line = Esps.Lines.Inst.Survivor[plr.Name]
												Line.From = Vector2.new(CurrentCamera.ViewportSize.X / 2, YPos)
												Line.To = Vector2.new(Position.X, Position.Y)
												Line.Visible = OnScreen
												Line.Color = Esps.Colors.Survivor.Highlight.Line.Color
											end
										else
											if Esps.Lines.Inst.Survivor[plr.Name] then
												Esps.Lines.Inst.Survivor[plr.Name]:Destroy()
												Esps.Lines.Inst.Survivor[plr.Name] = nil
											end
										end
									end
								end
							end
						end
					else
						for name, line in pairs(Esps.Lines.Inst.Survivor) do
							line:Destroy()
							Esps.Lines.Inst.Survivor[name] = nil
						end
					end
				elseif Esp_method == "Drawing" then
				end
			else
				for _, player in pairs(players:GetChildren()) do
					if player ~= nil then
						if player:GetAttribute("team") == "killer" then
							if player:FindFirstChild("Esp_killer") then
								player.Esp_killer:Destroy()
							end
						end
					end
				end
				for _, player in pairs(players:GetChildren()) do
					if player ~= nil then
						if player:GetAttribute("team") == "survivor" then
							if player:FindFirstChild("Esp_survivor") then
								player.Esp_survivor:Destroy()
							end
						end
					end
				end
				for name, line in pairs(Esps.Lines.Inst.Killer) do
					if line then
						line:Destroy()
					end
					Esps.Lines.Inst.Killer[name] = nil
				end
				for name, line in pairs(Esps.Lines.Inst.Survivor) do
					if line then
						line:Destroy()
					end
					Esps.Lines.Inst.Survivor[name] = nil
				end
			end
		end)
	end)
	EspTab_GroupBox_1:AddDivider()
	EspTab_GroupBox_1:AddToggle("EspTab_GroupBox_1_Esp_killer", {
		Text = "Esp killer",
		Default = Esps.Killer,
		Callback = function(V)
			Esps.Killer = V
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	})
	EspTab_GroupBox_1:AddToggle("EspTab_GroupBox_1_Esp_survivor", {
		Text = "Esp survivor",
		Default = Esps.Survivor,
		Callback = function(V)
			Esps.Survivor = V
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	})
	local EspTab_TabBox_1 = EspTab:AddTabbox({
		Side = "Right",
		Name = "tabbox_1",
		PopOut = false
	})
	local EspTab_TabBox_1_Tab_1 = EspTab_TabBox_1:AddTab("Color", "palette")
	local EspTab_TabBox_1_Tab_1_DependencyBox = EspTab_TabBox_1_Tab_1:AddDependencyBox()
	local EspTab_TabBox_1_Tab_1_Toggle_Killer = EspTab_TabBox_1_Tab_1_DependencyBox:AddToggle("EspTab_TabBox_1_Tab_1_Enable_Line_Killer", {
		Text = "Enable line (Killer)",
		Default = Esps.Colors.Killer.Highlight.Line.Enabled,
		Callback = function(V)
			Esps.Colors.Killer.Highlight.Line.Enabled = V
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	})
	EspTab_TabBox_1_Tab_1_Toggle_Killer:AddColorPicker("EspTab_TabBox_1_Tab_1_Killer_color", {
		Default = Esps.Colors.Killer.Highlight.Line.Color,
		Text = "Line Color",
		Callback = function(V)
			Esps.Colors.Killer.Highlight.Line.Color = V
		end
	})
	local EspTab_TabBox_1_Tab_1_Toggle_Survivor = EspTab_TabBox_1_Tab_1_DependencyBox:AddToggle("EspTab_TabBox_1_Tab_1_Enable_Line_Survivor", {
		Text = "Enable line (Survivor)",
		Default = Esps.Colors.Survivor.Highlight.Line.Enabled,
		Callback = function(V)
			Esps.Colors.Survivor.Highlight.Line.Enabled = V
		end,
		Risky = false,
		Disabled = false,
		Visible = true
	})
	EspTab_TabBox_1_Tab_1_Toggle_Survivor:AddColorPicker("EspTab_TabBox_1_Tab_1_Survivor_color", {
		Default = Esps.Colors.Survivor.Highlight.Line.Color,
		Text = "Line color",
		Callback = function(V)
			Esps.Colors.Survivor.Highlight.Line.Color = V
		end
	})
	EspTab_TabBox_1_Tab_1_DependencyBox:SetupDependencies({
		{
			Dropdowns.EspTab_GroupBox_1_Esp_method,
			"Highlight"
		}
	})
	--[[
	local Event = game:GetService("ReplicatedStorage"):FindFirstChild("remotes"):FindFirstChild("abilities")
	Event:FireServer(
		"doomsday"
	)]]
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
