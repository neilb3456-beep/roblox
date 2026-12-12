--!strict

export type MutationDefinition = {
	name: string,
	recipe: {string},
	clue: string,
	ability: string,
	color: Color3,
}

local mutations: {[string]: MutationDefinition} = {
	Emberling = {name = "Emberling", recipe = {"Fire"}, clue = "Feed it warm, spicy things.", ability = "Pepper Dash", color = Color3.fromRGB(255, 102, 77)},
	Sproutkin = {name = "Sproutkin", recipe = {"Nature"}, clue = "Try fresh, growing foods.", ability = "Vine Hop", color = Color3.fromRGB(110, 220, 127)},
	Voltbit = {name = "Voltbit", recipe = {"Electric"}, clue = "It likes things that fizz and spark.", ability = "Zip", color = Color3.fromRGB(255, 224, 89)},
	Sunflare = {name = "Sunflare", recipe = {"Fire", "Nature"}, clue = "Mix a little heat with something that grows.", ability = "Warm Bloom", color = Color3.fromRGB(255, 164, 82)},
	Stormbud = {name = "Stormbud", recipe = {"Nature", "Electric"}, clue = "Pair a living snack with a spark.", ability = "Static Bounce", color = Color3.fromRGB(77, 219, 188)},
	PlasmaPuff = {name = "Plasma Puff", recipe = {"Fire", "Electric"}, clue = "Heat and electricity make a bright surprise.", ability = "Spark Dash", color = Color3.fromRGB(216, 111, 255)},
}

return table.freeze(mutations)
