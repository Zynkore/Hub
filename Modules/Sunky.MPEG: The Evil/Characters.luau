local Module = {}
function Module:GetCharacters(Lib, IsLinoria, IsKVersion)
	if Lib ~= nil then
		if IsLinoria then
			if IsKVersion then
				return {}
			else
				return {}
			end
		else
			if IsKVersion then
				return {}
			else
				return {}
			end
		end
	end
	return {"Error"}
end
return Module
