-- Original procedural mascot: a soft dumpling with asymmetric sprout ears.
local Creature={}
local C=require(script.Parent.GameConfig)
local cream=Color3.fromHex("FFF3DB")
local ink=Color3.fromHex("302F4B")
function Creature.Create(mutation)
 local assets=script.Parent.Parent:FindFirstChild("CreatureAssets")
 local template=assets and assets:FindFirstChild(mutation=="Mochi" and "MochiBase" or mutation)
 if template then
  local sculpted=template:Clone(); sculpted.Name=mutation; sculpted:PivotTo(CFrame.identity)
  return sculpted
 end
 local model=Instance.new("Model"); model.Name="Mochi"
 local info=C.MutationById[mutation]
 local color=info and info.Color or Color3.fromHex("D2B6F4")
 local function part(name,size,pos,col,shape)
  local p=Instance.new("Part"); p.Name=name; p.Size=size; p.CFrame=CFrame.new(pos); p.Color=col
  p.Shape=shape or Enum.PartType.Ball; p.Material=Enum.Material.SmoothPlastic
  p.Anchored=true; p.CanCollide=false; p.CanTouch=false; p.CanQuery=false; p.CastShadow=true
  p.Parent=model; return p
 end
 local body=part("Body",Vector3.new(3.5,3,2.8),Vector3.new(0,1.9,0),color); model.PrimaryPart=body
 part("Belly",Vector3.new(2.6,2.05,0.55),Vector3.new(0,1.5,-1.25),cream)
 for _,x in {-1,1} do
  part("Foot",Vector3.new(1.2,0.7,1.4),Vector3.new(x,0.45,-0.35),color)
  local ear=part("Ear",Vector3.new(0.85,1.9,0.85),Vector3.new(x*1.1,3.65,0.15),color)
  ear.CFrame*=CFrame.Angles(0,0,x*0.35)
  part("Eye",Vector3.new(0.99,1.19,0.5),Vector3.new(x*0.78,2.25,-1.29),cream)
  part("Pupil",Vector3.new(0.55,0.75,0.23),Vector3.new(x*0.78,2.24,-1.57),ink)
  part("Gleam",Vector3.new(0.21,0.24,0.1),Vector3.new(x*0.78-0.11,2.43,-1.7),Color3.new(1,1,1))
  part("Cheek",Vector3.new(0.6,0.27,0.16),Vector3.new(x*1.18,1.65,-1.34),Color3.fromHex("F3A9B3"))
 end
 part("Mouth",Vector3.new(0.61,0.36,0.2),Vector3.new(0,1.49,-1.57),ink)
 part("Tooth",Vector3.new(0.21,0.19,0.15),Vector3.new(0.12,1.6,-1.7),cream,Enum.PartType.Block)
 if mutation=="Sproutkin" or mutation=="Stormbud" or mutation=="Sunflare" then
  for i=-1,1 do
   local leaf=part("Leaf",Vector3.new(0.85,0.3,2),Vector3.new(i*0.6,3.6,0),Color3.fromHex("5FB786"))
   leaf.CFrame*=CFrame.Angles(0,i*0.7,i*0.4)
  end
 end
 if mutation=="Emberling" or mutation=="Sunflare" then
  for i=1,5 do
   local p=part("Flame",Vector3.new(0.65,1.4,0.65),Vector3.new((i-3)*0.53,2.4+(i%2)*0.5,1.05),Color3.fromHex("FF864F"))
   p.Material=Enum.Material.Neon
  end
 end
 if mutation=="Voltbit" or mutation=="Stormbud" then
  for _,x in {-1,1} do
   part("Antenna",Vector3.new(0.18,1.5,0.18),Vector3.new(x*1.2,4.1,0.2),ink,Enum.PartType.Block)
   local p=part("Spark",Vector3.one*0.65,Vector3.new(x*1.2,4.85,0.2),Color3.fromHex("D7FFF0")); p.Material=Enum.Material.Neon
  end
 end
 if mutation=="PlasmaPuff" then
  for i=1,7 do
   local a=i*math.pi*2/7
   local p=part("Orbit",Vector3.one*0.5,Vector3.new(math.cos(a)*2.3,2+math.sin(a)*1.5,0.3),Color3.fromHex("75ECED")); p.Material=Enum.Material.Neon
  end
  part("Crown",Vector3.new(0.9,1.9,0.9),Vector3.new(0,4.4,0.1),Color3.fromHex("C3A6FF"))
 end
 model:PivotTo(CFrame.new()); return model
end
function Creature.CreatePet()
 local model=Instance.new("Model"); model.Name="Pipseed"
 local function piece(name,size,pos,color,shape,rotation)
  local p=Instance.new("Part"); p.Name=name; p.Size=size; p.Shape=shape or Enum.PartType.Ball
  p.Color=Color3.fromHex(color); p.Material=Enum.Material.SmoothPlastic; p.CFrame=CFrame.new(pos)*(rotation or CFrame.identity)
  p.Anchored=true; p.CanCollide=false; p.CanTouch=false; p.CanQuery=false; p.Parent=model; return p
 end
 local body=piece("SeedBody",Vector3.new(1.5,1.7,1.2),Vector3.new(0,1,0),"84B978"); model.PrimaryPart=body
 piece("FacePatch",Vector3.new(1.05,.9,.25),Vector3.new(0,.95,-.53),"F5E6BC")
 for _,side in {-1,1} do
  piece("Foot",Vector3.new(.53,.38,.65),Vector3.new(side*.5,.18,-.1),"698A60")
  piece("Eye",Vector3.new(.22,.3,.13),Vector3.new(side*.32,1.12,-.69),"373C3B")
  piece("Cheek",Vector3.new(.24,.15,.1),Vector3.new(side*.54,.82,-.66),"EFA5A8")
  piece("LeafArm",Vector3.new(.8,.3,.45),Vector3.new(side*.95,1.15,0),"5EAE7D",nil,CFrame.Angles(0,0,side*.35))
  piece("CrownLeaf",Vector3.new(.55,1.05,.3),Vector3.new(side*.35,2.1,0),"59AB74",nil,CFrame.Angles(0,0,side*.5))
 end
 piece("Stem",Vector3.new(.15,.7,.15),Vector3.new(0,1.9,0),"6D8B5D",Enum.PartType.Block)
 piece("Mouth",Vector3.new(.18,.15,.08),Vector3.new(0,.78,-.71),"4C5143")
 model:PivotTo(CFrame.identity); return model
end
-- A forest spirit unlocked through the Meadow challenge. Local cosmetic geometry;
-- combat authority and unlock state stay on the server.
function Creature.CreateGuardian()
 local model=Instance.new("Model"); model.Name="ThornheartGuardian"
 local function piece(name,size,pos,color,shape,material,angle)
  local p=Instance.new("Part"); p.Name=name; p.Size=size; p.Shape=shape or Enum.PartType.Ball
  p.Color=Color3.fromHex(color); p.Material=material or Enum.Material.SmoothPlastic
  p.CFrame=CFrame.new(pos)*(angle or CFrame.identity); p.Anchored=true; p.CanCollide=false
  p.CanTouch=false; p.CanQuery=false; p.Parent=model; return p
 end
 local bark=piece("Trunk",Vector3.new(3.5,4.3,2.5),Vector3.new(0,3.25,0),"6E8063")
 model.PrimaryPart=bark
 piece("Chest",Vector3.new(2.1,2.45,.5),Vector3.new(0,3.35,-1.15),"A9C881")
 piece("Heart",Vector3.new(.8,1.05,.3),Vector3.new(0,3.4,-1.49),"D8EF9A",nil,Enum.Material.Neon)
 piece("Head",Vector3.new(3.3,2.6,2.5),Vector3.new(0,6.2,-.25),"8BAE75")
 piece("Muzzle",Vector3.new(1.9,.85,.55),Vector3.new(0,5.65,-1.37),"DAE6AE")
 for _,side in {-1,1} do
  piece("Brow",Vector3.new(.95,.28,.4),Vector3.new(side*.77,6.62,-1.28),"556750")
  piece("Eye",Vector3.new(.52,.68,.28),Vector3.new(side*.72,6.18,-1.45),"FAF7D6")
  piece("Pupil",Vector3.new(.24,.42,.16),Vector3.new(side*.72,6.15,-1.65),"3E4B49")
  piece("Arm",Vector3.new(1.15,3.5,1.2),Vector3.new(side*2.15,3.65,-.1),"749467",nil,nil,CFrame.Angles(0,0,side*.28))
  piece("Claw",Vector3.new(.8,1.1,.95),Vector3.new(side*2.6,1.8,-.3),"B7D98B")
  piece("Foot",Vector3.new(1.35,1.35,1.7),Vector3.new(side*1.15,.75,-.35),"566F54")
  piece("Horn",Vector3.new(.7,1.8,.7),Vector3.new(side*1.15,7.8,-.15),"B8D28D",nil,nil,CFrame.Angles(0,0,-side*.4))
  piece("Canopy",Vector3.new(2.6,1.45,1.55),Vector3.new(side*1.05,7.55,.1),"5EAD78")
 end
 piece("ForeheadLeaf",Vector3.new(1.15,1.7,.38),Vector3.new(0,7.43,-1.0),"68C48A",nil,nil,CFrame.Angles(.3,0,.12))
 piece("Tail",Vector3.new(1.1,3.6,1.1),Vector3.new(0,2.3,1.55),"638862",nil,nil,CFrame.Angles(.45,0,0))
 piece("TailBud",Vector3.new(1.8,1.3,1.2),Vector3.new(0,1.15,2.7),"91C286")
 model:PivotTo(CFrame.identity)
 return model
end
return Creature
