-- Parametric, original Snack Village. All output remains in GeneratedFolder.
local G={Attributes={Seed=17}}
function G.OnGenerate(params,root)
 local V=Vector3.new; local rgb=Color3.fromHex
 local palette={grass=rgb("719459"),cream=rgb("EFE3C8"),road=rgb("B1A3B4"),ink=rgb("5A526C"),wood=rgb("65372B"),leaf=rgb("72AE88")}
 local function p(name,size,pos,color,shape,mat)
  local a=Instance.new("Part"); a.Name=name; a.Size=size; a.CFrame=CFrame.new(pos); a.Color=color; a.Anchored=true
  a.TopSurface=Enum.SurfaceType.Smooth; a.BottomSurface=Enum.SurfaceType.Smooth; a.Material=mat or Enum.Material.SmoothPlastic
  if shape then a.Shape=shape end
  a.Parent=root; return a
 end
 local function ball(n,s,pos,c) return p(n,s,pos,c,Enum.PartType.Ball) end
 local function cylinder(n,s,pos,c)
  local a=p(n,s,pos,c,Enum.PartType.Cylinder); a.CFrame*=CFrame.Angles(0,0,math.pi/2); return a
 end
 local function sign(text,pos,width,color)
  local board=p("Sign",V(width,3.2,0.5),pos,color or palette.ink,nil,Enum.Material.WoodPlanks)
  board.CanCollide=false; board.CanTouch=false
  local trim=p("SignLowerTrim",V(width+.5,.23,.65),pos+V(0,-1.63,0),rgb("E2BC81"),nil,Enum.Material.Metal)
  trim.CanCollide=false; trim.CanTouch=false
  local gui=Instance.new("SurfaceGui"); gui.Face=Enum.NormalId.Front; gui.CanvasSize=Vector2.new(width*50,160); gui.Parent=board
  local label=Instance.new("TextLabel"); label.Size=UDim2.fromScale(1,1); label.BackgroundTransparency=1; label.Text=text; label.TextColor3=palette.cream; label.Font=Enum.Font.FredokaOne; label.TextScaled=true; label.Parent=gui
  local back=gui:Clone(); back.Face=Enum.NormalId.Back; back.Parent=board
 end
 local function tree(x,z,s)
  local assets=game:GetService("ReplicatedStorage"):FindFirstChild("EnvironmentAssets")
  local template=assets and assets:FindFirstChild("SnackTree")
  if template then
   local sculpt=template:Clone(); sculpt.Name="OrchardTree"; sculpt:ScaleTo(s*1.5)
   local _,extent=sculpt:GetBoundingBox()
   sculpt:PivotTo(CFrame.new(x,extent.Y*.5+.5,z)*CFrame.Angles(0,x*.71+z*.39,0)); sculpt.Parent=root
   return
  end
  p("Trunk",V(0.8*s,3*s,0.8*s),V(x,1.8*s,z),palette.wood,nil,Enum.Material.Wood)
  ball("Canopy",V(4.7*s,4.1*s,4.5*s),V(x,4*s,z),palette.leaf)
  ball("CanopyLight",V(3.7*s,3.7*s,3.5*s),V(x-1*s,5.1*s,z-.5*s),rgb("98C790"))
 end
 -- Dragonhaven joinery. Decor has no collision or physics cost on the walkways.
 local red,jade,brass,tile,stone=rgb("982F2B"),rgb("1F4A3D"),rgb("D8AB4B"),rgb("283A47"),rgb("B9AE99")
 local function decor(n,size,pos,c,m,roll)
  local a=p(n,size,pos,c,nil,m)
  a.CanCollide=false; a.CanTouch=false; a.CanQuery=false
  if roll then a.CFrame*=CFrame.Angles(0,0,roll) end
  return a
 end
 local function lantern(x,y,z,s)
  local center=V(x,y,z)
  local silk=ball("VermilionSilk",V(1.55,1.95,1.55)*s,center,rgb("F45127"))
  silk.CanCollide=false; silk.Material=Enum.Material.Neon
  for _,k in {-1,1} do
   decor("GiltLanternCap",V(.98,.2,.98)*s,center+V(0,k*.86*s,0),brass,Enum.Material.Metal)
  end
  decor("LanternCord",V(.1,1.1,.1)*s,center+V(0,1.47*s,0),palette.wood,Enum.Material.Wood)
  decor("SilkTassel",V(.18,.76,.18)*s,center-V(0,1.31*s,0),red,Enum.Material.Fabric)
  local glow=Instance.new("PointLight")
  glow.Color=rgb("FFA24D"); glow.Range=9*s; glow.Brightness=.78; glow.Parent=silk
 end
 -- Each side of the hip roof sweeps up in three progressively steeper facets.
 local function eaves(x,y,z,width,depth)
  local center=V(x,y,z)
  decor("VermilionLintel",V(width*.79,.86,depth*.56),center-V(0,.78,0),red,Enum.Material.Wood)
  decor("GiltFascia",V(width*.8,.15,depth*.57),center-V(0,1.18,0),brass,Enum.Material.Metal)
  for _,side in {-1,1} do
   for _,facet in {{0,.30,0,0},{.30,.43,0,.024},{.43,.5,.024,.065}} do
    local a,b,ya,yb=table.unpack(facet)
    local rise=math.atan2(yb-ya,b-a)*side
    local mid=center+V(side*width*(a+b)/2,width*(ya+yb)/2,0)
    local span=width*math.sqrt((b-a)^2+(yb-ya)^2)+.13
    decor("CloudEave",V(span,.6,depth),mid,tile,Enum.Material.Slate,rise)
    decor("GiltEdge",V(span,.15,depth+.1),mid-V(0,.26,0),brass,Enum.Material.Metal,rise)
   end
   do
    local face=side
    local r=decor("HipRoof",V(width*.83,.55,depth*.58),center+V(0,depth*.145,face*depth*.234),tile,Enum.Material.Slate)
    r.CFrame*=CFrame.Angles(face*.52,0,0)
   end
   decor("Bracket",V(width*.17,.48,depth*.55),center+V(side*width*.302,-1.4,0),jade,Enum.Material.Wood,side*.31)
  end
  decor("Crest",V(width*.86,.53,.63),center+V(0,depth*.30,0),brass,Enum.Material.Metal)
 end
 local function gate(x,z,y,width)
  for _,side in {-1,1} do
   local px=x+side*width*.31
   decor("LacquerPillar",V(1.22,y-1,1.22),V(px,(y+1)/2,z),red,Enum.Material.Wood)
   decor("CarvedFoot",V(2.15,1.86,2.15),V(px,1.72,z),stone,Enum.Material.Granite)
   for _,level in {2.67,y-3,y-2.4} do
    decor("PillarCollar",V(1.65,.28,1.65),V(px,level,z),brass,Enum.Material.Metal)
   end
   lantern(x+side*width*.39,y-2.65,z+1.44,1.25)
  end
  eaves(x,y,z,width,6)
 end
 local function house(x,z,col,roof,variant)
  variant=variant or 1
  p("Foundation",V(18,1.3,16),V(x,1,z),rgb("C8B8A0"),nil,Enum.Material.Sandstone)
  p("House",V(15,9,13),V(x,5.5,z),col,nil,Enum.Material.Brick)
  p("WallSill",V(16,.55,14),V(x,2,z),palette.cream,nil,Enum.Material.Sandstone)
  p("Cornice",V(16,.6,14),V(x,9.9,z),palette.cream,nil,Enum.Material.Sandstone)
  p("RoofLip",V(18,0.8,16),V(x,10.2,z),roof,nil,Enum.Material.Slate)
  for _,side in {-1,1} do
   local r=p("PitchedRoof",V(9.8,0.8,16),V(x+side*3.7,12.3,z),roof,nil,Enum.Material.Slate); r.CFrame*=CFrame.Angles(0,0,-side*0.5)
   for strip=-3,3 do
    local tile=p("RoofTileCourse",V(9.65,.13,1.85),V(0,0,0),strip%2==0 and roof or roof:Lerp(rgb("E8D4B5"),.12),nil,Enum.Material.Slate)
    tile.CFrame=r.CFrame*CFrame.new(0,.47,strip*2.05)
    tile.CanCollide=false
   end
   p("EaveBeam",V(.5,.5,16.5),V(x+side*8.2,10.5,z),palette.wood,nil,Enum.Material.Wood)
   p("CornerPilaster",V(.7,8,.85),V(x+side*7.2,5.8,z+6.75),palette.cream,nil,Enum.Material.Sandstone)
   p("TimberPost",V(.45,8,.55),V(x+side*7.6,5.8,z+6.98),palette.wood,nil,Enum.Material.Wood)
   p("WindowFrame",V(3.8,4.1,.45),V(x+side*4.5,6,z+6.65),palette.cream,nil,Enum.Material.Sandstone)
   p("Window",V(2.9,3.1,.4),V(x+side*4.5,6,z+6.92),rgb("6C9EAB"),nil,Enum.Material.Glass)
   p("Mullion",V(.22,3.3,.5),V(x+side*4.5,6,z+7.14),palette.cream,nil,Enum.Material.Wood)
   p("WindowSill",V(4.5,.36,.7),V(x+side*4.5,3.9,z+7.1),rgb("CFB999"),nil,Enum.Material.Sandstone)
   local box=p("FlowerBox",V(4.2,.68,1.15),V(x+side*4.5,3.65,z+7.45),palette.wood,nil,Enum.Material.WoodPlanks)
   box.CanCollide=false
   for bloom=1,3 do
    local flower=ball("WindowFlower",V(.7,.7,.7),V(x+side*4.5+(bloom-2)*1.1,4.13,z+7.54),bloom%2==0 and rgb("F1AF8B") or rgb("E7D69C"))
    flower.CanCollide=false
   end
   local shutter=p("Shutter",V(.7,3.3,.33),V(x+side*6.5,6,z+6.95),roof,nil,Enum.Material.WoodPlanks)
   shutter.CanCollide=false
  end
  p("DoorArch",V(4.2,6.3,.6),V(x,4.15,z+6.73),palette.cream,nil,Enum.Material.Sandstone)
  p("DoorInset",V(3.2,5.5,.35),V(x,3.8,z+7.12),rgb("5E554D"),nil,Enum.Material.WoodPlanks)
  p("Door",V(2.6,5.2,.42),V(x,3.7,z+7.32),palette.wood,nil,Enum.Material.WoodPlanks)
  ball("Doorknob",V(.3,.3,.3),V(x+.8,3.5,z+7.6),rgb("F2D48C")).Material=Enum.Material.Metal
  p("DoorCanopy",V(5.5,.5,2),V(x,7.5,z+7.5),roof,nil,Enum.Material.Slate)
  for _,side in {-1,1} do
   local brace=p("CanopyBrace",V(.35,2.7,.35),V(x+side*2.3,6.7,z+7.55),palette.wood,nil,Enum.Material.Wood)
   brace.CFrame*=CFrame.Angles(0,0,side*.4)
   local lantern=ball("DoorLantern",V(.85,.85,.85),V(x+side*3.45,6.6,z+7.65),rgb("F9DA9A"))
   lantern.Material=Enum.Material.Glass; lantern.CanCollide=false
   local lamp=Instance.new("PointLight"); lamp.Color=rgb("FFE1A7"); lamp.Brightness=.45; lamp.Range=9; lamp.Shadows=false; lamp.Parent=lantern
  end
  p("GableBeam",V(8,.45,.65),V(x,10.7,z+8.05),palette.cream,nil,Enum.Material.Wood)
  p("RoofRidge",V(.7,.7,17),V(x,14.3,z),rgb("7B594D"),nil,Enum.Material.Wood)
  p("Chimney",V(2,4,2),V(x+4,13,z+3),palette.cream,nil,Enum.Material.Brick)
  p("ChimneyCap",V(2.7,.4,2.7),V(x+4,15,z+3),rgb("BDA88B"),nil,Enum.Material.Sandstone)
  local smoke=Instance.new("ParticleEmitter"); smoke.Name="HearthSmoke"; smoke.Rate=.7; smoke.Lifetime=NumberRange.new(2,3); smoke.Speed=NumberRange.new(.6,1.2)
  smoke.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,.5),NumberSequenceKeypoint.new(1,2.8)})
  smoke.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.8),NumberSequenceKeypoint.new(1,1)})
  smoke.Color=ColorSequence.new(rgb("CFC9BA")); smoke.Parent=p("ChimneySmokeSource",V(.1,.1,.1),V(x+4,15.35,z+3),palette.cream)
  if variant==2 then
   p("BalconyDeck",V(6,.45,3.2),V(x,7.75,z+8.3),rgb("A97759"),nil,Enum.Material.WoodPlanks)
   for _,side in {-1,1} do p("BalconyPost",V(.38,2.4,.38),V(x+side*2.7,9,z+9.55),palette.wood,nil,Enum.Material.Wood) end
   p("BalconyRail",V(6,.4,.45),V(x,10,z+9.55),palette.wood,nil,Enum.Material.Wood)
  elseif variant==3 then
   p("DormerWall",V(4.2,2.9,2.8),V(x-3,13,z+2),col,nil,Enum.Material.Brick)
   p("DormerGlass",V(2.2,1.8,.3),V(x-3,13.3,z+3.5),rgb("84B5BB"),nil,Enum.Material.Glass)
   p("DormerRoof",V(5.2,.5,3.7),V(x-3,14.7,z+2),roof,nil,Enum.Material.Slate)
  end
 end
 -- Identity-oriented first part keeps procedural regeneration pivots stable.
 local origin=p("GenerationOrigin",V(.1,.1,.1),V(0,0,0),palette.grass)
 origin.Transparency=1; origin.CanCollide=false; origin.CanTouch=false; origin.CanQuery=false
 -- Terraced stone lanes follow the orchard, with open sightlines to the first pickup.
 local function lane(axis,first,last,center,drift)
  local function offset(t) return center+drift*math.sin((t-35)*.051) end
  for t=first,last,5 do
   local o=offset(t)
   local slope=math.atan2(offset(t+2.5)-offset(t-2.5),5)
   local cf=axis=="z" and CFrame.new(o,.84,t)*CFrame.Angles(0,slope,0)
    or CFrame.new(t,.82,o)*CFrame.Angles(0,math.pi*.5-slope,0)
   local slab=p("GardenWay",V(15.6,.45,5.55),V(0,0,0),t%3==0 and stone or rgb("C0B7A5"),nil,Enum.Material.Cobblestone)
   slab.CFrame=cf
   for _,side in {-1,1} do
    local border=decor("CurbStone",V(1.15,.55,4.96),V(0,0,0),rgb("897966"),Enum.Material.Slate)
    border.CFrame=cf*CFrame.new(side*(7.8+.17*math.cos(t)),0,0)
   end
  end
 end
 lane("z",-90,35,0,3.6)
 lane("x",-80,75,5,4.1)
 cylinder("CrossingCourt",V(.4,28,28),V(-3,.91,1),stone).Material=Enum.Material.Cobblestone
 params:Pause()
 -- Arrival plaza, fountain and bespoke welcome arch.
 cylinder("Plaza",V(.5,40,40),V(0,1.1,55),rgb("CBB994")).Material=Enum.Material.Limestone
 -- Carved stone inlay gives the broad arrival platform rhythm from ground view.
 for i=1,20 do
  local angle=i*math.pi/10
  local x,z=math.cos(angle)*16,55+math.sin(angle)*16
  local tile=p("PlazaInlay",V(2.1,.08,3),V(x,1.39,z),i%2==0 and rgb("CFB9AA") or rgb("E3C8A8"),nil,Enum.Material.Sandstone)
  tile.CFrame*=CFrame.Angles(0,-angle,0)
 end
 for _,side in {-1,1} do
  p("PlazaGardenBorder",V(1.1,.5,25),V(side*20,1.5,56),rgb("DAC7A7"),nil,Enum.Material.Sandstone)
  for i=1,5 do
   local x,z=side*(22+i%2*2),38+i*7
   ball("GardenShrub",V(2.5,1.8,2.5),V(x,1.8,z),i%2==0 and rgb("639B72") or rgb("83B488"))
   for j=1,3 do ball("GardenBloom",V(.55,.45,.55),V(x+(j-2)*.7,2.7,z+(j%2)*.6),i%2==0 and rgb("F1B09B") or rgb("EAD49A")) end
  end
 end
 -- Keep the welcome arch behind the default gameplay camera; its old back
 -- face covered the upper sky on every spawn capture.
 for _,x in {-17,17} do p("WelcomePost",V(1.5,11,1.5),V(x,6,82),palette.wood,nil,Enum.Material.Wood) end
 sign("DRAGONHAVEN",V(0,12,82),35,rgb("678E7D"))
 cylinder("FountainBase",V(1,12,12),V(0,1.7,43),palette.cream)
 local fountainWater=cylinder("FountainWater",V(.4,10,10),V(0,2.3,43),rgb("68D5C1")); fountainWater.Material=Enum.Material.Glass
 cylinder("StatuePlinth",V(2,4.5,4.5),V(0,3,43),jade).Material=Enum.Material.Marble
 gate(0,35,14,31)
 sign("FEED IT!",V(0,11,36.04),16,jade)
 for _,side in {-1,1} do
  for i=1,3 do
   local z=38-i*8
   local x=side*(19+i%2*3)
   tree(x,z,2.15+(i%2)*.46)
   local rock=decor("GardenRock",V(4+i,2.7,3.4),V(x-side*3,.84,z+2),stone,Enum.Material.Rock,side*.24)
   rock.Shape=Enum.PartType.Ball
  end
 end
 -- Market stalls.
 p("MarketPatio",V(42,.4,34),V(-39,1,-31),rgb("EDDCC1"))
 for i=1,3 do
  local x=-58+i*10
  p("MarketCounter",V(8,3,4),V(x,2.7,-30),palette.wood,nil,Enum.Material.WoodPlanks)
  for _,dx in {-3.7,3.7} do p("StallPost",V(.4,7,.4),V(x+dx,4.6,-31),palette.wood) end
  for k=1,8 do p("AwningStripe",V(1.05,.4,7),V(x-4+k,8.1,-31),k%2==0 and rgb("F2B08C") or palette.cream) end
  for k=1,4 do ball("DisplayFruit",V(1.2,1.2,1.2),V(x-3+k*1.3,4.8,-30),rgb("E78587")) end
 end
 sign("FRUIT MARKET",V(-38,9.3,-26),19,jade)
 house(-45,33,rgb("F0BEA1"),rgb("C47E84"),1); house(-70,30,rgb("E1CFAB"),rgb("8BA8A5"),2)
 house(-68,61,rgb("C1BCD9"),rgb("9582AD"),3); params:Pause()
 eaves(-39,11.8,-32,38,10)
 eaves(48,12.9,-34,33,19)
 eaves(-39,13.5,-76,38,23)
 eaves(82,16.8,27,46,7)
 eaves(0,22,-97,39,10)
 for _,x in {-54,-43,-32,-21,36,60} do
  lantern(x,8.5,x<0 and -27 or -24,.92)
 end
 -- Park with pond, bridges and benches.
 cylinder("PondRim",V(.6,27,27),V(47,1,41),palette.cream)
 cylinder("Pond",V(.3,24,24),V(47,1.45,41),rgb("83C4CA"))
 for k=1,10 do p("BridgePlank",V(5,.5,1.7),V(47,2,32+k*1.8),palette.wood) end
 for _,x in {31,64} do
  p("BenchSeat",V(6,.5,2),V(x,2.3,57),palette.wood)
  p("BenchBack",V(6,2,.4),V(x,3.2,58),palette.wood)
  for _,dx in {-2,2} do p("BenchLeg",V(.4,1.7,1.5),V(x+dx,1.5,57),palette.ink) end
 end
 sign("NIBBLE PARK",V(47,6,65),22,rgb("6B957B"))
 -- Power station: striped stacks, coils and neon cores.
 p("PowerPad",V(33,.6,28),V(48,1,-29),rgb("9CA3B9"))
 p("PowerBuilding",V(22,10,15),V(48,6,-34),rgb("C6AF90"),nil,Enum.Material.Brick)
 p("PowerRoof",V(25,1,18),V(48,11.3,-34),palette.ink,nil,Enum.Material.Metal)
 p("PowerParapet",V(26,1.2,1.3),V(48,12,-25.5),rgb("5D6677"),nil,Enum.Material.Metal)
 for _,x in {39,57} do
  p("PowerPilaster",V(1.6,10.5,1.2),V(x,6,-25.9),red,nil,Enum.Material.Sandstone)
  p("PowerWindow",V(3.2,4,.4),V(x,7,-25.1),rgb("A8DFD9"),nil,Enum.Material.Glass)
  p("PowerWindowBar",V(.3,4,.5),V(x,7,-24.8),rgb("5D6677"),nil,Enum.Material.Metal)
 end
 p("PowerEntryFrame",V(5.2,6.7,.8),V(48,4.6,-25.8),rgb("E1D4B9"),nil,Enum.Material.Sandstone)
 p("PowerEntry",V(3.8,5.7,.5),V(48,4,-25.3),rgb("364956"),nil,Enum.Material.Metal)
 p("PowerEntryAwning",V(7,.6,2),V(48,8.2,-25.1),rgb("E7B778"),nil,Enum.Material.Metal)
 for _,x in {39,56} do
  cylinder("Transformer",V(6,4,4),V(x,4,-20),palette.ink)
  for y=3,7,1.2 do cylinder("CopperCoil",V(.5,5,5),V(x,y,-20),rgb("E7B778")) end
  ball("PowerCore",V(2,2,2),V(x,8,-20),rgb("A7F0E7")).Material=Enum.Material.Neon
 end
 sign("FIZZWORKS",V(48,9,-42),22,palette.ink)
 -- Laboratory with a round reactor and edible experiment trays.
 p("LabPad",V(36,.5,29),V(-39,1,-71),palette.cream)
 p("Lab",V(29,11,19),V(-39,6.5,-76),stone,nil,Enum.Material.Brick)
 p("LabRoof",V(32,.8,22),V(-39,12.4,-76),rgb("6E638C"),nil,Enum.Material.Slate)
 p("LabCornice",V(32,.7,1.1),V(-39,11.8,-65.8),rgb("F0DBB8"),nil,Enum.Material.Sandstone)
 for _,x in {-51,-27} do
  p("LabFacadePillar",V(1.2,10,1.3),V(x,6.6,-65.8),rgb("E6D8C4"),nil,Enum.Material.Sandstone)
  p("LabPillarCapital",V(2,.6,1.8),V(x,11,-65.7),rgb("F2DFC3"),nil,Enum.Material.Sandstone)
 end
 for _,x in {-48,-30} do
  p("LabWindowFrame",V(7.7,5.7,.5),V(x,7,-66),rgb("E8DDCF"),nil,Enum.Material.Sandstone)
  p("LabWindow",V(6.8,4.8,.4),V(x,7,-65.6),rgb("6BBDBB"),nil,Enum.Material.Glass)
  p("LabWindowCross",V(.28,5,.48),V(x,7,-65.3),rgb("E8DDCF"),nil,Enum.Material.Metal)
 end
 p("LabEntry",V(4.5,6.5,.5),V(-39,4.8,-65.4),rgb("534A6C"),nil,Enum.Material.Metal)
 p("LabEntryCanopy",V(7,.65,2.2),V(-39,8.3,-64.9),rgb("8A78AA"),nil,Enum.Material.Slate)
 local reactor=cylinder("LabReactor",V(7,6,6),V(-39,16,-76),rgb("AAF0D7")); reactor.Material=Enum.Material.Glass
 p("ReactorCrown",V(7,.6,7),V(-39,19.6,-76),rgb("D7C29A"),nil,Enum.Material.Metal)
 sign("MUTATION LAB",V(-39,10,-64),27,rgb("8A78AA"))
 -- Cavern: an open entrance and glowing crystal grove.
 for i=0,9 do
  local a=i*math.pi/9
  ball("CavernRock",V(10,15,11),V(55+math.cos(a)*19,5+math.sin(a)*5,-75-math.sin(a)*11),rgb("807689"))
 end
 p("WarmStone",V(31,.4,20),V(55,1,-73),rgb("AD8991"))
 for i=1,9 do
  local x=39+(i*7%30); local z=-76-(i*5%9)
  local crystal=p("CrystalSpire",V(2,4+i%4,2),V(x,3,-76-(i*5%9)),rgb("FFB08B"),nil,Enum.Material.Neon)
  crystal.CFrame*=CFrame.Angles(.15,i,.3)
 end
 sign("EMBER GROTTO",V(55,10,-62),29,rgb("946F89")); params:Pause()
 -- Open arena: inlay and outer ruins frame combat without trapping players.
 cylinder("Arena",V(.8,50,50),V(82,1,6),rgb("9E92A9")).Material=Enum.Material.Sandstone
 cylinder("ArenaInset",V(.2,43,43),V(82,1.5,6),rgb("CDBCA7")).Material=Enum.Material.Sandstone
 for i=1,16 do
  local angle=i*math.pi/8
  local x,z=82+math.cos(angle)*22.2,6+math.sin(angle)*22.2
  local tile=p("ArenaRune",V(2.7,.08,.65),V(x,1.7,z),i%2==0 and rgb("778B78") or rgb("B39573"),nil,Enum.Material.Sandstone)
  tile.CFrame*=CFrame.Angles(0,-angle,0)
 end
 for _,x in {65,99} do
  p("ArenaBackPlinth",V(5,1.2,5),V(x,1.8,27),rgb("8F816F"),nil,Enum.Material.Sandstone)
  p("ArenaBackColumn",V(2.5,12,2.5),V(x,8,27),rgb("B8A98C"),nil,Enum.Material.Sandstone)
  p("ArenaColumnCapital",V(4.5,1.2,4),V(x,14,27),rgb("D6C4A0"),nil,Enum.Material.Sandstone)
  local lantern=ball("ArenaLantern",V(1.7,1.7,1.7),V(x,15.7,26.3),rgb("B9E3A3")); lantern.Material=Enum.Material.Neon
  local lamp=Instance.new("PointLight"); lamp.Color=rgb("D7E8A9"); lamp.Brightness=.55; lamp.Range=11; lamp.Shadows=false; lamp.Parent=lantern
 end
 p("ArenaPediment",V(39,1.8,3),V(82,15.2,27),rgb("716979"),nil,Enum.Material.Sandstone)
 p("ArenaPedimentCap",V(41,.55,3.7),V(82,16.3,27),rgb("D0BA90"),nil,Enum.Material.Sandstone)
 -- Hang the lettering ahead of and below the pediment so the stone beam cannot occlude the SurfaceGui.
 sign("BRAMBLE GOLEM",V(82,11.8,22.8),25,rgb("5E566C"))
 -- Next-region landmark, visibly sealed until level 15.
 for _,x in {-11,11} do p("GateTower",V(5,16,5),V(x,8,-97),rgb("BBA7C9")) end
 p("GateArch",V(27,3,6),V(0,17,-97),rgb("BBA7C9"))
 p("BeyondMist",V(17,13,1),V(0,7,-98),rgb("92CFC7"),nil,Enum.Material.Glass).Transparency=.35
 sign("SUNNY MEADOW",V(0,19,-93),32,rgb("6F8E99"))
 sign("LEVEL 5  /  FIRST ADVENTURE",V(0,12,-93),28,rgb("8F819C"))
 -- Aetherwild's wooded saddle joins the village and meadow into walkable land.
 -- Ground and coastline are authored by tools/BakeDragonhaven.luau.
 for i=1,18 do
  local x=83+i*7
  local z=math.sin(i*.7)*2.7
  local slab=p("CrossingStone",V(5.9,.32,9.5),V(x,.88,z),i%3==0 and rgb("C5BA9F") or rgb("D7C9AE"),nil,Enum.Material.Sandstone)
  slab.CFrame*=CFrame.Angles(0,math.sin(i*.63)*.09,0)
 end
 for _,x in {108,146,184} do
  for _,side in {-1,1} do
   local pos=V(x,2.1,side*10)
   p("CrossingMarker",V(2.2,3.1,2.2),pos,rgb("A99B81"),nil,Enum.Material.Sandstone)
   local cap=p("CrossingMarkerCap",V(2.8,.4,2.8),pos+V(0,1.8,0),rgb("D8BF8C"),nil,Enum.Material.Sandstone)
   cap.CFrame*=CFrame.Angles(0,.14*side,0)
  end
 end
 sign("AETHERWILD CROSSING",V(142,9,-14),34,rgb("546F64"))
 -- The first forest landmark uses varied branch silhouettes and layered crowns.
 local function ancientTree(x,z,index)
  local scale=1+(index%3)*.18
  local bark=rgb(index%2==0 and "554D43" or "675445")
  local crown=rgb(index%2==0 and "426D56" or "527E62")
  local trunk=p("AncientTrunk",V(3.3*scale,14*scale,3.3*scale),V(x,7*scale,z),bark,nil,Enum.Material.Wood)
  trunk.CFrame*=CFrame.Angles(0,index*.37,.08*(index%2==0 and 1 or -1))
  for b=1,4 do
   local angle=index*.77+b*math.pi*.52
   local reach=4.5+(b%2)*2
   local branch=p("AncientBranch",V(1.35*scale,9*scale,1.35*scale),V(x+math.cos(angle)*reach*.48,12*scale,z+math.sin(angle)*reach*.48),bark,nil,Enum.Material.Wood)
   branch.CFrame*=CFrame.Angles(math.sin(angle)*.7,0,-math.cos(angle)*.7)
   ball("AncientCanopy",V(10*scale,7*scale,9*scale),V(x+math.cos(angle)*reach,16*scale+(b%2)*1.5,z+math.sin(angle)*reach),crown).Material=Enum.Material.Grass
  end
  ball("AncientCrown",V(11*scale,8*scale,11*scale),V(x,19*scale,z),rgb("66926A")).Material=Enum.Material.Grass
 end
 for i,pos in {{103,-42},{134,-34},{120,-91},{157,-63},{173,-107}} do
  ancientTree(pos[1],pos[2],i); params:Pause()
 end
 for i=1,13 do
  local angle=i*2.39996
  local radius=12+(i*11%31)
  local x,z=129+math.cos(angle)*radius,-64+math.sin(angle)*radius
  if math.abs(z)>17 then
   local stalk=p("WhisperMushroomStem",V(.8,2.2,.8),V(x,1.8,z),rgb("E4D8BB"),nil,Enum.Material.SmoothPlastic)
   stalk.CanCollide=false
   local cap=ball("WhisperMushroomCap",V(3.2,1.1,3.2),V(x,3.1,z),i%3==0 and rgb("A68BA8") or rgb("BD806E"))
   cap.CanCollide=false
  end
 end
 -- A broken stone sanctuary and mountain silhouette invite later exploration.
 for _,x in {151,174} do
  for _,z in {-100,-77} do
   p("SanctuaryPlinth",V(4,1,4),V(x,1.1,z),rgb("9A9D8C"),nil,Enum.Material.Sandstone)
   p("SanctuaryPillar",V(2.2,10,2.2),V(x,6.2,z),rgb("B7B6A1"),nil,Enum.Material.Sandstone)
   p("SanctuaryCapital",V(3.6,1,3.6),V(x,11.3,z),rgb("D7CBB0"),nil,Enum.Material.Sandstone)
  end
 end
 p("SanctuaryLintel",V(28,2,4),V(162.5,12.5,-100),rgb("9D9D91"),nil,Enum.Material.Sandstone)
 for i=1,7 do
  local x=167+math.cos(i*2.1)*(17+i%3*6)
  local z=-123+math.sin(i*2.1)*(12+i%2*8)
  local stone=ball("DragonspireCrag",V(10+i%3*5,15+i%4*8,10+i%2*5),V(x,7+i%4*2,z),i%2==0 and rgb("6C7474") or rgb("818578"))
  stone.Material=Enum.Material.Slate
 end
 cylinder("MeadowArrival",V(.4,22,22),V(230,1,54),rgb("E9D7AE"))
 p("MeadowMainPath",V(8,.25,103),V(230,.9,0),rgb("E7D1A5"))
 p("MeadowCrossPath",V(99,.25,7),V(230,.95,-15),rgb("E7D1A5"))
 cylinder("MeadowRing",V(.2,71,71),V(230,1,-25),rgb("C8B7A1"))
 cylinder("MeadowClearing",V(.26,64,64),V(230,1.12,-25),rgb("A8CC8B"))
 for _,x in {187,273} do
  p("MeadowArborPost",V(1,9,1),V(x,5,48),rgb("89725C"))
  ball("MeadowLantern",V(2.4,2.4,2.4),V(x,10,48),rgb("FFE6A3")).Material=Enum.Material.Neon
 end
 sign("SUNNY MEADOW",V(230,11,66),32,rgb("678B6B"))
 sign("SIX SEEDS  •  TWO BRAMBLELINGS",V(230,7,64),35,rgb("8B816D"))
 for i=1,12 do
  local angle=i*math.pi/6
  local x,z=230+math.cos(angle)*55,math.sin(angle)*55
  if i==3 then x,z=248,58 end -- Keep the arrival platform and camera clear.
  tree(x,z,.8+(i%3)*.18)
  if i%2==0 then
   local stoneX,stoneZ=x*.7+230*.3,z*.7
   if stoneX<215 and math.abs(stoneZ)<14 then stoneZ=stoneZ<0 and -17 or 17 end
   local monolith=p("Sunstone",V(2.4,4,2.4),V(stoneX,3,stoneZ),i%4==0 and rgb("F7D691") or rgb("D7B9A3"))
   monolith.CFrame*=CFrame.Angles(.05,i*.4,.07)
  end
  params:Pause()
 end
 for i=1,52 do
  local angle=i*2.39996; local radius=18+(i*17%49)
  local x,z=230+math.cos(angle)*radius,math.sin(angle)*radius
  if math.abs(x-230)>6 or math.abs(z)>7 then
   p("MeadowFlowerStem",V(.14,.65,.14),V(x,1.4,z),rgb("6F9A66"))
   ball("MeadowPetal",V(.75,.35,.75),V(x,1.85,z),i%3==0 and rgb("F0B2C1") or i%3==1 and rgb("F7E3A0") or rgb("C6B4E5"))
  end
 end
 for _,x in {201,259} do
  p("BrambleMound",V(10,2.8,8),V(x,1.7,-30),rgb("866E5C"),Enum.PartType.Ball)
  for j=1,4 do
   local spike=p("BrambleThorn",V(.7,4,.7),V(x+(j-2.5)*1.7,4,-30),rgb("6D654F"),Enum.PartType.Block)
   spike.CFrame*=CFrame.Angles(0,0,(j-2.5)*.23)
  end
 end
 sign("ROOT NESTS",V(230,6,-47),22,rgb("756853"))
 -- Boundary planting, clustered flowers, street lamps.
 local random=Random.new(params.Attributes.Seed)
 for i=1,36 do
  local a=i*math.pi*2/36; if i%9~=0 then tree(math.cos(a)*101,math.sin(a)*101,1.35+random:NextNumber()*1.6) end; params:Pause()
 end
 for _,pos in {V(-23,0,48),V(26,0,69),V(-25,0,20),V(68,0,68),V(-65,0,-4),V(27,0,-48),V(-68,0,-48)} do tree(pos.X,pos.Z,1) end
 for _,z in {-55,-15,25,70} do
  for _,x in {-12,12} do
   p("LampPost",V(.45,7,.45),V(x,4.5,z),palette.ink)
   lantern(x,7.1,z+.71,.76)
  end
 end
 for i=1,34 do
  local x=random:NextNumber(-90,90); local z=random:NextNumber(18,88)
  if math.abs(x)>21 then
   p("FlowerStem",V(.15,.7,.15),V(x,1,z),palette.leaf)
   ball("Flower",V(.8,.4,.8),V(x,1.5,z),i%2==0 and rgb("F1ADBB") or rgb("F7DB8F"))
  end
 end
end
return G
