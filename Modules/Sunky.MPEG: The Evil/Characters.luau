local Module = {}
function Module:GetCharacters(Library, IsLinoria, IsKVersion)
	if IsLinoria then
		if IsKVersion then
			return {
				"  <--- Normals --->",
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
				"  <--- Evils --->",
				"Evil sonic",
				"Tails.",
				"ynuks",
				"And",
				"funX",
				"kolossus"
			}
		else
			return {
				"  <--- Normals --->",
				"Tails",
				"Knucles",
				"Robotnik",
				"Amy",
				"Crem",
				"Silly",
				"Sonic",
				"  <--- Evils --->",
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
function Module:GetCharacterCallback(V)

end
return Module
