local Library = nil
local ThemeManager = nil
local SaveManager = nil

-- Backup
local repo = "https://raw.githubusercontent.com/Zynkore/Librarys/refs/heads/main/User/Sunky.MPEG%20The%20Evil/Linoria"
local Path = "Zynkore Hub/Librarys/Linoria"
if isfile(Path .. "/Linoria.luau") then
	Library = loadstring(readfile(Path .. "/Linoria.luau"))()
else
	writefile(Path .. "/Linoria.luau", game:HttpGet(repo .. "/Linoria.luau"))
	Library = loadstring(readfile(Path .. "/Linoria.luau"))
end
if isfile(Path .. "/addons/ThemeManager.luau") then
	ThemeManager = loadstring(readfile(Path .. "/addons/ThemeManager.luau"))()
else
	writefile(Path .. "/addons/ThemeManager.luau", game:HttpGet(repo .. "/addons/ThemeManager.luau"))
	ThemeManager = loadstring(readfile(Path .. "/addons/ThemeManager.luau"))
end
if isfile(Path .. "/addons/SaveManager.luau") then
	SaveManager = loadstring(readfile(Path .. "/addons/SaveManager.luau"))()
else
	writefile(Path .. "/addons/SaveManager.luau", game:HttpGet(repo .. "/addons/SaveManager.luau"))
	SaveManager = loadstring(readfile(Path .. "/addons/SaveManager.luau"))
end
