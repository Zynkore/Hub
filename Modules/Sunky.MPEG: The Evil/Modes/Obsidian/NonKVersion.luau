local Module = {}

local Shared = {
	Library = nil,
	SaveManager = nil,
	ThemeManager = nil
}
function Module:SetLibrary(Lib)
	Shared.Library = Lib
end
function Module:SetSaveManager(Manager)
	Shared.SaveManager = Manager
end
function Module:SetThemeManager(Manager)
	Shared.ThemeManager = Manager
end
function Module:Setup()
	if Library ~= nil then
		
	end
end
return Module
