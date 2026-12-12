-- Studio-only traversal checks using live world geometry. Never ship as a gameplay Script.
assert(game:GetService("RunService"):IsStudio())
local S=require(game.ServerScriptService.Services.GameService)
local report={Passed={},Failed={}}
local function check(name,fn)
 local ok,err=pcall(fn); table.insert(ok and report.Passed or report.Failed,ok and name or name..": "..tostring(err))
end
local exclude={workspace.Edibles,workspace.BrambleGolem}
for _,enemy in S.MeadowEnemies do table.insert(exclude,enemy.Model) end
for _,player in game.Players:GetPlayers() do if player.Character then table.insert(exclude,player.Character) end end
local params=RaycastParams.new(); params.FilterType=Enum.RaycastFilterType.Exclude; params.FilterDescendantsInstances=exclude; params.RespectCanCollide=true
local function ground(pos)
 return workspace:Raycast(pos+Vector3.new(0,2,0),Vector3.new(0,-14,0),params)
end
check("Arrival and return portals land on solid meadow",function()
 for _,pos in {Vector3.new(230,3,53),Vector3.new(230,3,65)} do
  local hit=ground(pos); assert(hit and hit.Position.Y>.4 and hit.Position.Y<2.3,"Unsafe landing at "..tostring(pos))
 end
end)
check("All six seed pickups sit above reachable ground",function()
 for i=1,6 do
  local food=S.Foods["Meadow_"..i]; local hit=ground(food.Position)
  assert(hit and food.Position.Y-hit.Position.Y<5 and food.Position.Y-hit.Position.Y>0,"Unreachable seed "..i)
 end
end)
check("Central walking route has no solid head-height blockage",function()
 for z=53,-45,-4 do
  local from=Vector3.new(230,3.5,z); local hit=workspace:Raycast(from,Vector3.new(0,0,-4),params)
  if hit then error("Blocked at z="..z.." by "..hit.Instance:GetFullName()) end
 end
end)
check("Monster growth leaves free space at meadow spawn",function()
 local hit=workspace:GetPartBoundsInBox(CFrame.new(230,5,53),Vector3.new(6,5,6),OverlapParams.new())
 local blocking={}
 for _,part in hit do if part.CanCollide and part.Position.Y>2.1 then table.insert(blocking,part.Name) end end
 assert(#blocking==0,"Blocking props: "..table.concat(blocking,","))
end)
check("Village and meadow share a safe walkable crossing",function()
 for x=87,206,7 do
  local hit=ground(Vector3.new(x,3,0))
  assert(hit and hit.Position.Y>.35 and hit.Position.Y<2.5,"Missing crossing ground at x="..x)
 end
end)
check("Crossing respects level gate and changes district",function()
 local player=game.Players:GetPlayers()[1]
 assert(player and player.Character and S.Players[player],"Test player unavailable")
 local data=S.Players[player].Data
 local oldXP,oldRegion=data.XP,data.Region
 local oldPivot=player.Character:GetPivot()
 data.XP=0; data.Region=false; player:SetAttribute("CurrentStage","SnackVillage")
 player.Character:PivotTo(CFrame.new(168,5,0))
 task.wait(.65)
 assert(player:GetAttribute("CurrentStage")=="SnackVillage" and player.Character:GetPivot().Position.X<160,"Level gate allowed crossing")
 data.XP=1800
 player.Character:PivotTo(CFrame.new(168,5,0))
 task.wait(.65)
 assert(player:GetAttribute("CurrentStage")=="SunnyMeadow" and data.Region,"Unlocked crossing failed")
 player.Character:PivotTo(CFrame.new(135,5,0))
 task.wait(.65)
 assert(player:GetAttribute("CurrentStage")=="SnackVillage","Walking home failed")
 data.XP, data.Region=oldXP,oldRegion
 player.Character:PivotTo(oldPivot)
end)
local value=Instance.new("StringValue"); value.Name="MapValidationResult"; value.Value=game.HttpService:JSONEncode(report); value.Parent=workspace
print("FEEDIT_MAP_QA "..value.Value)
