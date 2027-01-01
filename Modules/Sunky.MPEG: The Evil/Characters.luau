local Module = {}
function Module:GetCharacters(IsLinoria, IsKVersion)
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
		if IsKVersion then
			return {}
		else
			return {}
		end
	end
end
return Module
