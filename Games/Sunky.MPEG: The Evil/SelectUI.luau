function GetRef(Ref)
	if cloneref then
		return cloneref(Ref)
	elseif clonereference then
		return clonereference(Ref)
	end
	return Ref
end
function New(ClassName, Propertys)
	if ClassName ~= nil then
		local Inst = Instance.new(ClassName)
		for PropName, Value in pairs(Propertys or {}) do
			Inst[PropName] = Value
		end
		return Inst
	end
end
function RandomName(Size)
	local Hash = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()-_=+[]{}<>?/|~`'"
	local Result = ""
	if typeof(Size) == "number" then
		for i = 1, Size do
			local Random = math.random(1, #Hash)
			Result ..= Hash:sub(Random, Random)
		end
	elseif typeof(Size) == "string" then
		local NewSize = tonumber(Size)
		for i = 1, NewSize do
			local Random = math.random(1, #Hash)
			Result ..= Hash:sub(Random, Random)
		end
	end
	return Result
end
local Base = (gethui and GetRef(gethui()) or GetRef(game:GetService("CoreGui")))
local ScreenGui = New("ScreenGui", {
	Name = "SelectUI_" .. RandomName(128),
	IgnoreGuiInset = true,
	Parent = Base
})
if ScreenGui then
	local Path = "Zynkore Hub/Sunky.MPEG The Evil"
	local Image1 = ""
	local Image2 = ""
	if isfile(Path .. "/Assets/Images/ObsidianPreview.jpg") then
		Image1 = getcustomasset(Path .. "/Assets/Images/ObsidianPreview.jpg")
	else
		writefile(Path .. "/Assets/Images/ObsidianPreview.jpg", game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Games/Sunky.MPEG%3A%20The%20Evil/Images/ObsidianPreview.jpg"))
		Image1 = getcustomasset(Path .. "/Assets/Images/ObsidianPreview.jpg")
	end
	if isfile(Path .. "/Assets/Images/LinoriaPreview.png") then
		Image2 = getcustomasset(Path .. "/Assets/Images/LinoriaPreview.png")
	else
		writefile(Path .. "/Assets/Images/LinoriaPreview.png", game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Games/Sunky.MPEG%3A%20The%20Evil/Images/LinoriaPreview.png"))
		Image2 = getcustomasset(Path .. "/Assets/Images/LinoriaPreview.png")
	end
	local TweenService = game:GetService("TweenService")
	local Window = New("Frame", {
		Name = "Window",
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromScale(0, 0),
		BackgroundColor3 = Color3.fromRGB(35, 35, 35),
		Parent = ScreenGui
	})
	New("UIGradient", {
		Rotation = 35,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 20)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(55, 55, 55)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20))
		}),
		Parent = Window
	})
	New("UIStroke", {
		Color = Color3.fromRGB(85, 85, 85),
		Thickness = 1,
		Parent = Window
	})
	local Background = New("TextButton", {
		Name = "Background",
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromScale(0, 0),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 1,
		Text = "",
		Visible = false,
		Active = true,
		AutoButtonColor = false,
		ZIndex = 2,
		Parent = Window
	})
	local Frame1 = New("ImageButton", {
		Name = "PreviewFrame1",
		Size = UDim2.fromScale(0.27, 0.43),
		Position = UDim2.fromScale(0.19, 0.285),
		BackgroundColor3 = Color3.fromRGB(25, 25, 25),
		BackgroundTransparency = 0,
		Image = Image1,
		ImageTransparency = 1,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = Window
	})
	New("UIStroke", {
		Color = Color3.fromRGB(105, 105, 105),
		Thickness = 1,
		Parent = Frame1
	})
	local Frame2 = New("ImageButton", {
		Name = "PreviewFrame2",
		Size = UDim2.fromScale(0.27, 0.43),
		Position = UDim2.fromScale(0.54, 0.285),
		BackgroundColor3 = Color3.fromRGB(25, 25, 25),
		BackgroundTransparency = 0,
		Image = Image2,
		ImageTransparency = 1,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = Window
	})
	New("UIStroke", {
		Color = Color3.fromRGB(105, 105, 105),
		Thickness = 1,
		Parent = Frame2
	})
	function CreatePreview(Frame, TitleText)
		local Preview = New("ImageLabel", {
			Name = "Preview",
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromScale(0, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = Frame.Image,
			ScaleType = Enum.ScaleType.Stretch,
			ZIndex = 5,
			Parent = Frame
		})
		local TitleFrame = New("Frame", {
			Name = "TitleFrame",
			Size = UDim2.new(1, 0, 0, 30),
			Position = UDim2.new(0, 0, 0, -40),
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BorderSizePixel = 0,
			ZIndex = 6,
			Parent = Frame
		})
		New("UIGradient", {
			Rotation = 0,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 15, 15)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(38, 38, 38)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
			}),
			Parent = TitleFrame
		})
		New("UIStroke", {
			Color = Color3.fromRGB(85, 85, 85),
			Thickness = 1,
			Parent = TitleFrame
		})
		local Accent = New("Frame", {
			Name = "Accent",
			Size = UDim2.new(0, 3, 0.55, 0),
			Position = UDim2.new(0, 0, 0.225, 0),
			BackgroundColor3 = Color3.fromRGB(175, 175, 175),
			BorderSizePixel = 0,
			ZIndex = 8,
			Parent = TitleFrame
		})
		local Title = New("TextLabel", {
			Name = "Title",
			Size = UDim2.new(0.9, 0, 1, 0),
			Position = UDim2.fromScale(0.05, 0),
			BackgroundTransparency = 1,
			Text = TitleText,
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 14,
			Font = Enum.Font.GothamBold,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 7,
			Parent = TitleFrame
		})
		return TitleFrame, Title, Preview, Accent
	end
	local TitleFrame1, Title1, Preview1, Accent1 = CreatePreview(Frame1, "Obsidian preview")
	local TitleFrame2, Title2, Preview2, Accent2 = CreatePreview(Frame2, "Linoria preview")
	local SelectButton = New("TextButton", {
		Name = "SelectButton",
		Size = UDim2.fromScale(0.3, 0.06),
		Position = UDim2.fromScale(0.35, 1.1),
		BackgroundColor3 = Color3.fromRGB(45, 45, 45),
		BorderSizePixel = 0,
		TextColor3 = Color3.fromRGB(245, 245, 245),
		Text = "Select this UI",
		TextSize = 15,
		Font = Enum.Font.GothamBold,
		AutoButtonColor = false,
		ZIndex = 8,
		Parent = Window
	})
	New("UIGradient", {
		Rotation = 0,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 30)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(75, 75, 75)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 30))
		}),
		Parent = SelectButton
	})
	New("UIStroke", {
		Color = Color3.fromRGB(110, 110, 110),
		Thickness = 1,
		Parent = SelectButton
	})
	local Selected = nil
	local Hovered = nil
	local Busy = false
	local Closing = false
	local ClosePending = false
	local Original = {
		[Frame1] = {
			Size = Frame1.Size,
			Position = Frame1.Position
		},
		[Frame2] = {
			Size = Frame2.Size,
			Position = Frame2.Position
		}
	}
	local OpenInfo = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	local CloseInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	function ClosePreview(Frame)
		if Closing then
			return
		end
		if Busy then
			ClosePending = true
			Hovered = nil
			Selected = nil
			return
		end
		Closing = true
		Busy = true
		Hovered = nil
		Selected = nil
		ClosePending = false
		TweenService:Create(SelectButton, CloseInfo, {
			Position = UDim2.fromScale(0.35, 1.1)
		}):Play()
		local Tween = TweenService:Create(Frame, CloseInfo, {
			Size = Original[Frame].Size,
			Position = Original[Frame].Position
		})
		Tween:Play()
		TweenService:Create(Background, CloseInfo, {
			BackgroundTransparency = 1
		}):Play()
		Tween.Completed:Wait()
		Frame1.ZIndex = 3
		Frame2.ZIndex = 3
		TitleFrame1.ZIndex = 6
		TitleFrame2.ZIndex = 6
		Title1.ZIndex = 7
		Title2.ZIndex = 7
		Preview1.ZIndex = 5
		Preview2.ZIndex = 5
		Accent1.ZIndex = 8
		Accent2.ZIndex = 8
		Background.Visible = false
		Busy = false
		Closing = false
	end
	function OpenPreview(Frame, Other, TitleFrame, OtherTitleFrame, Title, OtherTitle, Preview, OtherPreview, Accent, OtherAccent)
		if Busy or Closing or Selected or Hovered then
			return
		end
		Busy = true
		Hovered = Frame
		Background.Visible = true
		Frame.ZIndex = 4
		TitleFrame.ZIndex = 6
		Title.ZIndex = 7
		Preview.ZIndex = 5
		Accent.ZIndex = 8
		Other.ZIndex = 1
		OtherTitleFrame.ZIndex = 1
		OtherTitle.ZIndex = 1
		OtherPreview.ZIndex = 1
		OtherAccent.ZIndex = 1
		TweenService:Create(Background, OpenInfo, {
			BackgroundTransparency = 0.4
		}):Play()
		local Tween = TweenService:Create(Frame, OpenInfo, {
			Size = UDim2.fromScale(0.55, 0.68),
			Position = UDim2.fromScale(0.225, 0.12)
		})
		Tween:Play()
		Tween.Completed:Wait()
		Busy = false
		if ClosePending or Hovered ~= Frame then
			ClosePreview(Frame)
		end
	end
	Frame1.MouseEnter:Connect(function()
		OpenPreview(Frame1, Frame2, TitleFrame1, TitleFrame2, Title1, Title2, Preview1, Preview2, Accent1, Accent2)
	end)
	Frame2.MouseEnter:Connect(function()
		OpenPreview(Frame2, Frame1, TitleFrame2, TitleFrame1, Title2, Title1, Preview2, Preview1, Accent2, Accent1)
	end)
	Frame1.MouseLeave:Connect(function()
		if Selected == Frame1 or Hovered ~= Frame1 then
			return
		end
		ClosePreview(Frame1)
	end)
	Frame2.MouseLeave:Connect(function()
		if Selected == Frame2 or Hovered ~= Frame2 then
			return
		end
		ClosePreview(Frame2)
	end)
	Frame1.MouseButton1Click:Connect(function()
		if Closing or Selected or Hovered ~= Frame1 then
			return
		end
		Selected = Frame1
		ClosePending = false
		TweenService:Create(SelectButton, OpenInfo, {
			Position = UDim2.fromScale(0.35, 0.87)
		}):Play()
	end)
	Frame2.MouseButton1Click:Connect(function()
		if Closing or Selected or Hovered ~= Frame2 then
			return
		end
		Selected = Frame2
		ClosePending = false
		TweenService:Create(SelectButton, OpenInfo, {
			Position = UDim2.fromScale(0.35, 0.87)
		}):Play()
	end)
	Background.MouseButton1Click:Connect(function()
		if Closing or not Selected and not Hovered then
			return
		end
		ClosePreview(Selected or Hovered)
	end)
	SelectButton.MouseButton1Click:Connect(function()
		if Busy or Closing or not Selected then
			return
		end
		Busy = true
		Closing = true
		local Frame = Selected
		Selected = nil
		if Frame == Frame1 then
			loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Games/Sunky.MPEG%3A%20The%20Evil/Obsidian.luau"))()
		elseif Frame == Frame2 then
			loadstring(game:HttpGet("https://raw.githubusercontent.com/Zynkore/Hub/refs/heads/main/Games/Sunky.MPEG%3A%20The%20Evil/Linoria.luau"))()
		end
		local Tween = TweenService:Create(Window, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
			Position = UDim2.fromScale(1, 0)
		})
		Tween:Play()
		Tween.Completed:Wait()
		ScreenGui:Destroy()
	end)
end
