local Module = {}
function Module:GetCharacters(Library, IsLinoria, IsKVersion)
	if IsLinoria then
		if IsKVersion then
			return {
				"     <--- Normals --->",
				"Tails",
				"Knucles",
				"Robotnik",
				"Amy",
				"Crem",
				"Silly",
				"Sonic",
				"Metal sonic",
				"Metal knucles",
				"Trap",
				"Kaboom",
				"     <--- Evils --->",
				"Evil sonic",
				"Tails.",
				"ynuks",
				"And",
				"funX",
				"kolossus"
			}
		else
			return {
				"     <--- Normals --->",
				"Tails",
				"Knucles",
				"Robotnik",
				"Amy",
				"Crem",
				"Silly",
				"Sonic",
				"     <--- Evils --->",
				"Evil sonic",
				"Tails.",
				"And",
				"funX"
			}
		end
	else
		if Library == nil then warn("Lib not found") return {"Error, lib not found"} end
		if IsKVersion then
			return {
				Library:DropdownDivider("Normals"),
				"Tails",
				"Knucles",
				"Robotnik",
				"Amy",
				"Crem",
				"Silly",
				"Sonic",
				"Metal sonic",
				"Metal knucles",
				"Trap",
				"Kaboom",
				Library:DropdownDivider("Evils"),
				"Evil sonic",
				"Tails.",
				"ynuks",
				"And",
				"funX",
				"kolossus"
			}
		else
			return {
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
				"Tails.",
				"And",
				"funX",
			}
		end
	end
end
function Module:GetCharacterCallback(IsKUpdate, func)
	return function(V)
		if IsKUpdate then
			if V == "Tails" then
				func.UpdateSelectedCharacter("tlels")
			elseif V == "Knucles" then
				func.UpdateSelectedCharacter("knicknacks")
			elseif V == "Robotnik" then
				func.UpdateSelectedCharacter("robotnik")
			elseif V == "Amy" then
				func.UpdateSelectedCharacter("eemie")
			elseif V == "Crem" then
				func.UpdateSelectedCharacter("crem")
			elseif V == "Silly" then
				func.UpdateSelectedCharacter("silly")
			elseif V == "Sonic" then
				func.UpdateSelectedCharacter("sunky")
			elseif V == "Metal sonic" then
				func.UpdateSelectedCharacter("metulSunky")
			elseif V == "Metal knucles" then
				func.UpdateSelectedCharacter("metulKnicknacks")
			elseif V == "Trap" then
				func.UpdateSelectedCharacter("trap")
			elseif V == "Kaboom" then
				func.UpdateSelectedCharacter("kaboom")
			elseif V == "Evil sonic" then
				func.UpdateSelectedCharacter("sunky.mpeg")
			elseif V == "Tails." then
				func.UpdateSelectedCharacter("tlelsMerchandise")
			elseif V == "ynuks" then
				func.UpdateSelectedCharacter("ynuks")
			elseif V == "And" then
				func.UpdateSelectedCharacter("and")
			elseif V == "funX" then
				func.UpdateSelectedCharacter("funX")
			elseif V == "kolossus" then
				func.UpdateSelectedCharacter("kolossus")
			else
				func.UpdateSelectedCharacter("tlels")
			end
		else
			if V == "Tails" then
				func.UpdateSelectedCharacter("tlels")
			elseif V == "Knucles" then
				func.UpdateSelectedCharacter("knicknacks")
			elseif V == "Robotnik" then
				func.UpdateSelectedCharacter("robotnik")
			elseif V == "Amy" then
				func.UpdateSelectedCharacter("eemie")
			elseif V == "Crem" then
				func.UpdateSelectedCharacter("crem")
			elseif V == "Silly" then
				func.UpdateSelectedCharacter("silly")
			elseif V == "Sonic" then
				func.UpdateSelectedCharacter("sunky")
			elseif V == "Evil sonic" then
				func.UpdateSelectedCharacter("sunky.mpeg")
			elseif V == "Tails." then
				func.UpdateSelectedCharacter("tlelsMerchandise")
			elseif V == "And" then
				func.UpdateSelectedCharacter("ans")
			elseif V == "funX" then
				func.UpdateSelectedCharacter("funX")
			else
				func.UpdateSelectedCharacter("tlels")
			end
		end
	end
end
return Module
