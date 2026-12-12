--!strict

local Progression = {}

function Progression.xpForNextLevel(level: number): number
	return 50 + (level - 1) * 28
end

function Progression.levelForXp(xp: number, maxLevel: number): number
	local level = 1
	local remaining = xp
	while level < maxLevel do
		local needed = Progression.xpForNextLevel(level)
		if remaining < needed then
			break
		end
		remaining -= needed
		level += 1
	end
	return level
end

return table.freeze(Progression)
