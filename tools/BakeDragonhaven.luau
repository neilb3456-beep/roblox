-- Edit-mode terrain bake, once per empty FEED IT place. Revert via the saved pre-bake place.
-- Never replace another artist's sculpt. VillageGenerator still owns the architecture.
local terrain = workspace.Terrain
assert(game.PlaceId == 0 and workspace:FindFirstChild("FeedItWorld"), "Expected local FEED IT")
assert(terrain:CountCells() == 0, "Occupied terrain. Review a backup instead of overwriting it.")
local V, M = Vector3.new, Enum.Material
local function ridge(x,z,cx,cz,sx,sz,h)
 local d = ((x-cx)/sx)^2 + ((z-cz)/sz)^2
 return h * math.max(0,1-d)^1.45
end
local peaks = {
 {-158,-82,62,68,82}, {-110,-164,65,53,109}, {-71,-126,38,29,64},
 {-25,-191,67,62,78}, {32,-155,53,47,103}, {89,-198,61,52,140},
 {145,-158,54,38,96}, {214,-150,66,66,79}, {284,-101,70,52,62},
 {338,-53,38,58,51}, {-158,34,40,85,68}, {-97,117,55,41,60},
}
local function sample(x,z)
 local n = math.noise(x/24,z/24,1.43)
 local fine = math.noise(x/9,z/9,2.45)
 local margin = math.max(116-math.sqrt(x*x+z*z),
  86-math.sqrt((x-230)^2+z*z), 86-math.sqrt((x-126)^2+(z+13)^2),
  64-math.sqrt((x-126)^2+(z+79)^2))
 local edge = margin + n*15 + fine*5
 -- Keep the orchard, gates and arena on their original walkable datum.
 -- Surface reconstruction adds half a voxel above the occupancy height.
 local land = math.clamp(-1.35+math.min(0,edge-1)*.72,-14,-1.35)
 local bump = math.max(ridge(x,z,-75,1,17,14,4),ridge(x,z,-31,78,17,13,5),
  ridge(x,z,76,64,22,23,5),ridge(x,z,-21,-51,10,7,3),
  ridge(x,z,125,46,35,24,9),ridge(x,z,165,-57,29,19,5))
 local stream = math.abs(z-45-6*math.sin(x*.08))
 if x>90 and x<180 then
  land-=math.max(0,1-stream/13)*math.min(11,(x-90)*.6,(180-x)*.7)
  bump*=math.clamp((stream-9)/8,0,1)
 end
 local peak=0
 for _,r in peaks do
  peak=math.max(peak,ridge(x+n*10,z+fine*6,table.unpack(r)))
 end
 local h=land+bump
 if peak>0 then
  h=math.max(h,-6+peak*(1+.28*n+.13*fine)+math.sin(peak*.36)*1.7)
 end
 return math.min(h,208), h>9 and (n+fine*.45>.13 and M.LeafyGrass or M.Rock)
  or (h<-2.2 and M.Sand or M.Grass)
end
local lo,hi = V(-240,-20,-272), V(400,212,192)
local ny,nz=(hi.Y-lo.Y)/4,(hi.Z-lo.Z)/4
for x0=lo.X,hi.X-4,64 do
 local materials,occupancy={},{}
 for i=1,16 do
  local m,o={},{}
  materials[i]=m; occupancy[i]=o
  for j=1,ny do m[j]=table.create(nz,M.Air); o[j]=table.create(nz,0) end
  for k=1,nz do
   local h,top=sample(x0+i*4-2,lo.Z+k*4-2)
   for j=1,math.ceil((math.max(-4,h)-lo.Y)/4) do
    local y=lo.Y+4*(j-1)
    if y<h then
     m[j][k]=y<h-7 and M.Rock or top
     o[j][k]=math.min(1,(h-y)/4)
    else
     m[j][k]=M.Water; o[j][k]=1
    end
   end
  end
 end
 terrain:WriteVoxels(Region3.new(V(x0,lo.Y,lo.Z),V(x0+64,hi.Y,hi.Z)),4,materials,occupancy)
 task.wait()
end
terrain.WaterColor=Color3.fromHex("367F79")
terrain.WaterTransparency=.34
terrain.WaterWaveSize=.14
terrain.WaterWaveSpeed=9
terrain:SetAttribute("DragonhavenBake",1)
return {cells=terrain:CountCells(),bake=terrain:GetAttribute("DragonhavenBake")}
