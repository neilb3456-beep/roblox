--!strict

export type Element = "Fire" | "Nature" | "Electric"

export type FoodDefinition = {
	name: string,
	element: Element,
	xp: number,
	color: Color3,
	shape: Enum.PartType,
}

local foods: {[string]: FoodDefinition} = {
	Apple = {name = "Apple", element = "Nature", xp = 14, color = Color3.fromRGB(245, 82, 82), shape = Enum.PartType.Ball},
	Carrot = {name = "Carrot", element = "Nature", xp = 18, color = Color3.fromRGB(255, 151, 56), shape = Enum.PartType.Block},
	Berry = {name = "Star Berry", element = "Nature", xp = 20, color = Color3.fromRGB(175, 103, 255), shape = Enum.PartType.Ball},
	Melon = {name = "Melon Slice", element = "Nature", xp = 22, color = Color3.fromRGB(87, 214, 126), shape = Enum.PartType.Block},
	Pepper = {name = "Fire Pepper", element = "Fire", xp = 18, color = Color3.fromRGB(255, 84, 48), shape = Enum.PartType.Block},
	Cocoa = {name = "Cocoa Bun", element = "Fire", xp = 14, color = Color3.fromRGB(174, 99, 69), shape = Enum.PartType.Ball},
	Chili = {name = "Comet Chili", element = "Fire", xp = 22, color = Color3.fromRGB(255, 54, 101), shape = Enum.PartType.Block},
	Toast = {name = "Sun Toast", element = "Fire", xp = 16, color = Color3.fromRGB(255, 196, 74), shape = Enum.PartType.Block},
	Battery = {name = "Jelly Battery", element = "Electric", xp = 18, color = Color3.fromRGB(255, 228, 74), shape = Enum.PartType.Block},
	Gear = {name = "Sugar Gear", element = "Electric", xp = 20, color = Color3.fromRGB(88, 213, 226), shape = Enum.PartType.Cylinder},
	Soda = {name = "Fizz Soda", element = "Electric", xp = 16, color = Color3.fromRGB(84, 160, 255), shape = Enum.PartType.Cylinder},
	Crystal = {name = "Spark Crystal", element = "Electric", xp = 24, color = Color3.fromRGB(192, 129, 255), shape = Enum.PartType.Ball},
}

return table.freeze(foods)
