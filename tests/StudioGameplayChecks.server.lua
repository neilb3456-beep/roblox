-- Run only as a temporary Script in a local Studio playtest. Never deploy this file.
assert(game:GetService("RunService"):IsStudio(),"Studio only")
local Http=game:GetService("HttpService")
local report={Passed={},Failed={}}
local function check(name,fn)
 local ok,err=pcall(fn)
 if ok then table.insert(report.Passed,name) else table.insert(report.Failed,name..": "..tostring(err)) end
end
local S=require(game.ServerScriptService.Services.GameService)
local P=require(game.ServerScriptService.Services.ProfileStore)
local C=require(game.ReplicatedStorage.Shared.GameConfig)
local DNA=require(game.ReplicatedStorage.Shared.MutationDNA)
local player=game.Players:GetPlayers()[1]
local s=S.Players[player]
assert(s,"Runtime profile missing")
local function move(pos) player.Character:PivotTo(CFrame.new(pos+Vector3.new(0,2,3))); task.wait(.1) end
check("Native input reached authoritative server",function() assert(s.Data.XP>0,"E key did not consume food") end)
check("Three starter foods use saved sculpted meshes",function()
 for i=1,3 do assert(S.Foods["Trail_"..i].Main:IsA("MeshPart"),"Trail "..i.." still uses primitive geometry") end
end)
check("Food DNA is visible in server-owned player attributes",function()
 local mix=DNA.Mix(s.Data.Elements)
 assert(mix.Total>0 and player:GetAttribute("DNAStrength")>0)
 assert(math.abs(player:GetAttribute("NatureDNA")-mix.Nature)<.001)
end)
check("Pure DNA rules reject invalid input and honor hybrid recipes",function()
 assert(DNA.Mix({Nature=0/0,Fire=math.huge,Electric=-4}).Total==0)
 assert(DNA.Eligible({Nature=4,Electric=4},{Nature=4,Electric=4}))
 assert(not DNA.Eligible({Nature=4,Electric=4},{Nature=4,Electric=3}))
end)
check("World regeneration preserves identity pivot",function() assert(workspace.FeedItWorld.SnackVillage:GetPivot().UpVector.Y>.99) end)
check("Out-of-range request grants nothing",function()
 local xp=s.Data.XP; local ok=S.Feed(player,"Food_01_1"); assert(not ok and s.Data.XP==xp)
end)
check("Large food remains level gated",function()
 local f=S.Foods.Food_15_1; move(f.Position); local xp=s.Data.XP; s.FeedAt=0
 local ok,msg=S.Feed(player,"Food_15_1"); assert(not ok and msg=="Grow to level 15" and xp==s.Data.XP)
end)
check("Atomic claim rejects duplicate and rapid consumption",function()
 local f=S.Foods.Food_01_1; move(f.Position); s.FeedAt=0
 assert(S.Feed(player,"Food_01_1")); local xp=s.Data.XP; local coins=s.Data.Coins
 assert(not S.Feed(player,"Food_01_1")); assert(s.Data.XP==xp and s.Data.Coins==coins)
 assert(not S.Feed(player,"Food_01_2")); assert(s.Data.XP==xp)
end)
check("Malformed and forged remote requests grant nothing",function()
 local xp=s.Data.XP; local coins=s.Data.Coins; local mutation=s.Data.Mutation
 S.Handle(player,"Equip","PlasmaPuff"); S.Handle(player,"Feed",{}); S.Handle(player,"Coins","999999"); S.Handle(player,{},nil)
 assert(s.Data.XP==xp and s.Data.Coins==coins and s.Data.Mutation==mutation)
end)
check("Locked and malformed travel cannot enter Meadow",function()
 local stage=player:GetAttribute("CurrentStage"); local xp=s.Data.XP
 assert(C.Progress(xp)<5,"Run this gate check before QA progression")
 assert(not S.Travel(player,"Meadow")); assert(not S.Travel(player,"Elsewhere"))
 assert(player:GetAttribute("CurrentStage")==stage and s.Data.XP==xp)
end)
check("All six mutations discovered by consuming foods",function()
 for _,index in {1,6,11} do
  for k=1,4 do
   local id=string.format("Food_%02d_%d",index,k); local f=S.Foods[id]
   if f.Available then move(f.Position); task.wait(.6); assert(S.Feed(player,id)) end
  end
 end
 local n=0; for _ in s.Data.Mutations do n+=1 end; assert(n==6,"Unlocked "..n)
end)
check("Upgrade charges once and enforces cap",function()
 s.Data.Coins=1000
 for i=1,3 do local coins=s.Data.Coins; assert(S.Upgrade(player,"Reach")); assert(s.Data.Coins==coins-60*2^(i-1)) end
 local coins=s.Data.Coins; assert(not S.Upgrade(player,"Reach")); assert(s.Data.Coins==coins)
end)
check("Progression boundaries work through levels 15 and 100",function()
 local total=0
 for level=1,100 do
  assert(C.Progress(total)==level,"Boundary "..level)
  if level<100 then total+=C.RequiredXP(level) end
 end
 assert(C.Progress(1e8)==100)
end)
check("Unlocked travel moves safely between stages",function()
 local threshold=0; for level=1,4 do threshold+=C.RequiredXP(level) end
 s.Data.XP=math.max(s.Data.XP,threshold); s.TravelAt=0
 assert(S.Travel(player,"Meadow")); assert(player:GetAttribute("CurrentStage")=="SunnyMeadow")
 assert((player.Character.HumanoidRootPart.Position-Vector3.new(230,6,53)).Magnitude<8)
 assert(not S.Travel(player,"Village"),"Travel cooldown should block immediate repeat")
 s.TravelAt=0; assert(S.Travel(player,"Village")); assert(player:GetAttribute("CurrentStage")=="SnackVillage")
 assert((player.Character.HumanoidRootPart.Position-Vector3.new(0,6,57)).Magnitude<8)
end)
check("Six mutation abilities activate and cooldown is authoritative",function()
 for _,m in C.Mutations do
  s.Data.Mutation=m.Id; s.AbilityAt=0; move(Vector3.new(0,2,20))
  assert(S.Ability(player)); assert(not S.Ability(player))
 end
end)
check("Boss combo defeat pays once per contributor",function()
 move(S.Boss.Position+Vector3.new(0,0,-16)); s.MagnetUntil=0
 local coins=s.Data.Coins; local xp=s.Data.XP
 for i=1,12 do
  s.Data.Mutation=i%2==0 and "Emberling" or "Voltbit"; s.AbilityAt=0
  S.Ability(player)
  if S.Boss.Dead then break end
 end
 assert(S.Boss.Dead,"Boss did not resolve")
 assert(s.Data.Coins==coins+100 and s.Data.XP==xp+180,"Wrong reward")
 s.AbilityAt=0; S.Ability(player); assert(s.Data.Coins==coins+100)
end)
check("Development adapter saves a detached snapshot",function()
 assert(P.Save(player)); local saved=P.Memory[player.UserId]; assert(saved.XP==s.Data.XP and saved~=s.Data)
 local coins=saved.Coins; s.Data.Coins+=1; assert(saved.Coins==coins)
end)
check("Failed-load profile cannot overwrite saved progress",function()
 local profile=P.Profiles[player.UserId]; local before=Http:JSONEncode(P.Memory[player.UserId]); profile.Writable=false
 assert(not P.Save(player)); assert(before==Http:JSONEncode(P.Memory[player.UserId])); profile.Writable=true
end)
check("Food respawns after server timer",function()
 local f=S.Foods.Food_01_1
 if not f.Available then task.wait(C.FoodRespawn+1) end
 assert(f.Available and f.Prompt.Enabled and f.Main.Transparency==0)
end)
s.Data.Mutation="PlasmaPuff"; S.Push(player,"QA complete — inspect your new forms!"); move(Vector3.new(0,2,55))
report.Metrics=S.Metrics; report.Level=C.Progress(s.Data.XP)
local value=Instance.new("StringValue"); value.Name="FeedItQAResult"; value.Value=Http:JSONEncode(report); value.Parent=workspace
print("FEEDIT_QA "..value.Value)
