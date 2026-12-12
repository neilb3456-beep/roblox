--!strict
local C = {}
C.MaxLevel = 100
C.FeedCooldown = 0.55
C.FoodRespawn = 10
C.BaseReach = 13
C.AbilityCooldown = 7
C.CombatSlots = {
 M1={Cooldown=.65,Level=1},
 E={Cooldown=5,Level=2},
 R={Cooldown=11,Level=4},
 F={Cooldown=32,Level=7,Charge=100},
}
C.CombatNames = {
 Nature={M1="Seed snap",E="Vine lash",R="Thorn circle",F="Ancient Forest Awakening"},
 Fire={M1="Ember shot",E="Flame wave",R="Meteor bloom",F="Inferno Apocalypse"},
 Electric={M1="Spark bolt",E="Chain lightning",R="Thunder pulse",F="Storm Cataclysm"},
}
C.CombatDamage = {
 Nature={M1=10,E=25,R=34,F=88},
 Fire={M1=13,E=27,R=38,F=98},
 Electric={M1=11,E=23,R=33,F=90},
}
C.BossHealth = 420
C.WorldBoss = {Interval=900, Announce=60, Prepare=15, Duration=180, MaxHealth=840, Recovery=30}
C.DevelopmentData = true -- Isolated session adapter; never writes production data.
export type Food = {Id:string, Name:string, Family:string, XP:number, Coins:number, Level:number, Size:number, Color:Color3, Shape:string}
C.Foods = {
 {Id="Apple",Name="Blush apple",Family="Nature",XP=22,Coins=5,Level=1,Size=1.6,Color=Color3.fromHex("F46D7A"),Shape="Fruit"},
 {Id="Pear",Name="Pocket pear",Family="Nature",XP=24,Coins=5,Level=1,Size=1.5,Color=Color3.fromHex("CDE979"),Shape="Fruit"},
 {Id="Berry",Name="Cloudberry",Family="Nature",XP=26,Coins=6,Level=1,Size=1.4,Color=Color3.fromHex("B68CF0"),Shape="Fruit"},
 {Id="Carrot",Name="Crunch carrot",Family="Nature",XP=32,Coins=7,Level=2,Size=2,Color=Color3.fromHex("FFA460"),Shape="Crystal"},
 {Id="Melon",Name="Moon melon",Family="Nature",XP=65,Coins=12,Level=5,Size=3.6,Color=Color3.fromHex("83DFA2"),Shape="Fruit"},
 {Id="Battery",Name="Jelly battery",Family="Electric",XP=22,Coins=5,Level=1,Size=1.5,Color=Color3.fromHex("FFDD73"),Shape="Battery"},
 {Id="Soda",Name="Fizz can",Family="Electric",XP=26,Coins=6,Level=1,Size=1.7,Color=Color3.fromHex("70E3E6"),Shape="Battery"},
 {Id="Bulb",Name="Glow bulb",Family="Electric",XP=32,Coins=7,Level=2,Size=1.8,Color=Color3.fromHex("F8F0B0"),Shape="Fruit"},
 {Id="Coil",Name="Candy coil",Family="Electric",XP=70,Coins=14,Level=6,Size=3,Color=Color3.fromHex("A1B3FF"),Shape="Battery"},
 {Id="Generator",Name="Snack generator",Family="Electric",XP=155,Coins=30,Level=12,Size=5,Color=Color3.fromHex("6BD8DD"),Shape="Battery"},
 {Id="Pepper",Name="Pepper pop",Family="Fire",XP=22,Coins=5,Level=1,Size=1.6,Color=Color3.fromHex("FF7865"),Shape="Fruit"},
 {Id="Toast",Name="Lava toast",Family="Fire",XP=26,Coins=6,Level=1,Size=1.8,Color=Color3.fromHex("EAB274"),Shape="Cube"},
 {Id="Crystal",Name="Lava crystal",Family="Fire",XP=36,Coins=8,Level=3,Size=2.4,Color=Color3.fromHex("FF9966"),Shape="Crystal"},
 {Id="Meteor",Name="Meteor truffle",Family="Fire",XP=95,Coins=19,Level=8,Size=3.8,Color=Color3.fromHex("C77C9C"),Shape="Crystal"},
 {Id="Boulder",Name="Molten bonbon",Family="Fire",XP=210,Coins=42,Level=15,Size=6,Color=Color3.fromHex("EA745E"),Shape="Fruit"},
}
C.ById = {} :: {[string]:Food}
for _, f in C.Foods do C.ById[f.Id]=f end
C.Mutations = {
 {Id="Sproutkin",Name="Sproutkin",Family="Nature",Recipe={Nature=4},Ability="Vine pull",Description="Pull in up to 2 snacks from 22 studs.",Color=Color3.fromHex("A7E8AC")},
 {Id="Voltbit",Name="Voltbit",Family="Electric",Recipe={Electric=4},Ability="Chain spark",Description="Zap up to 3 nearby snacks.",Color=Color3.fromHex("F9DB7D")},
 {Id="Emberling",Name="Emberling",Family="Fire",Recipe={Fire=4},Ability="Fire breath",Description="Roast 3 snacks in front of you.",Color=Color3.fromHex("FFAC8C")},
 {Id="Stormbud",Name="Stormbud",Family="Electric",Recipe={Nature=4,Electric=4},Ability="Bioelectric bloom",Description="An 8-second snack magnet; faster feeding.",Color=Color3.fromHex("7EE5D5")},
 {Id="Sunflare",Name="Sunflare",Family="Fire",Recipe={Nature=4,Fire=4},Ability="Wildfire wave",Description="Harvest 5 snacks around you.",Color=Color3.fromHex("FFC977")},
 {Id="PlasmaPuff",Name="Plasma Puff",Family="Electric",Recipe={Fire=4,Electric=4},Ability="Plasma burst",Description="Burst 4 snacks in a wide radius.",Color=Color3.fromHex("C7A5FF")},
}
C.MutationById = {}
for _, m in C.Mutations do C.MutationById[m.Id]=m end
C.Cosmetics = {
 {Name="Golden dumpling",ProductId=0}, {Name="Rainbow orbit",ProductId=0},
 {Name="Legendary bloom",ProductId=0}, {Name="Stargazer bundle",ProductId=0}, {Name="VIP palette",ProductId=0},
}
function C.RequiredXP(level:number):number return 48 + (level-1)*18 end
function C.Progress(xp:number):(number,number,number)
 local level=1
 while level<C.MaxLevel and xp>=C.RequiredXP(level) do xp-=C.RequiredXP(level); level+=1 end
 return level,xp,C.RequiredXP(level)
end
function C.Growth(level:number):number return 0.7 + math.min(level-1,30)*0.065 end
return C
