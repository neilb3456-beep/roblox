-- Isolated Studio test. Measure the actual food anchor and terrain, not the generator inputs.
assert(game:GetService("RunService"):IsStudio())
local s=require(game.ServerScriptService.Services.GameService)
local results={Passed={},Failed={},FoodCount=0}
local terrain=workspace.Terrain
local filter=RaycastParams.new()
filter.FilterType=Enum.RaycastFilterType.Include
filter.FilterDescendantsInstances={terrain}
local function test(name,ok)
 table.insert(ok and results.Passed or results.Failed,name)
end
local buried={}
for id,food in s.Foods do
 results.FoodCount+=1
 local ray=workspace:Raycast(food.Position+Vector3.yAxis*30,-Vector3.yAxis*60,filter)
 if not ray or ray.Material==Enum.Material.Water or ray.Position.Y>food.Position.Y-.25 then
  table.insert(buried,id)
 end
end
results.Buried=buried
test("Pickup centers clear solid terrain",results.FoodCount==81 and #buried==0)
local village=workspace.FeedItWorld.SnackVillage
test("Curved paths generated",village.GenerationError=="" and village:FindFirstChild("GardenWay",true) and not village:FindFirstChild("RoadDash",true))
test("Lacquer gate regenerated",village:FindFirstChild("CloudEave",true) and village:FindFirstChild("VermilionSilk",true))
local count=0
for _,route in {{0,55},{0,-91},{-38,-18},{44,-10},{52,-57},{82,6},{230,53}} do
 local hit=workspace:Raycast(Vector3.new(route[1],20,route[2]),Vector3.new(0,-30,0),filter)
 if hit and hit.Position.Y>.25 and hit.Position.Y<1 then count+=1 end
end
test("Seven service areas retain original elevation",count==7)
local out=Instance.new("StringValue")
out.Name="DragonhavenTraversalResult"
out.Value=game.HttpService:JSONEncode(results)
out.Parent=workspace
