-- Temporary Studio-only integration script. Never ship inside ServerScriptService.
assert(game:GetService("RunService"):IsStudio())
local Http=game:GetService("HttpService")
local S=require(game.ServerScriptService.Services.GameService)
local C=require(game.ReplicatedStorage.Shared.GameConfig)
local player=game.Players:GetPlayers()[1]
local s=S.Players[player]
local report={Passed={},Failed={}}
local function check(name,fn)
 local ok,err=pcall(fn)
 table.insert(ok and report.Passed or report.Failed,ok and name or name..": "..tostring(err))
end
local function move(pos)
 player.Character:PivotTo(CFrame.new(pos+Vector3.new(0,2,0)))
 player.Character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero
 task.wait(.08)
end
check("Fresh profile cannot claim meadow food while locked",function()
 local f=S.Foods.Meadow_1; player:SetAttribute("CurrentStage","SunnyMeadow"); move(f.Position); s.FeedAt=0
 local xp=s.Data.XP; s.Data.Region=false
 local ok,msg=S.Feed(player,"Meadow_1")
 assert(not ok and msg=="Sunny Meadow is locked" and s.Data.XP==xp)
end)
check("Level-five gate denies early entry",function()
 s.Data.XP=0; player:SetAttribute("CurrentStage","SnackVillage"); move(Vector3.new(0,5,-91))
 assert(not S.EnterMeadow(player) and player:GetAttribute("CurrentStage")=="SnackVillage")
end)
check("Level-five gate opens and teleports player to meadow",function()
 local total=0; for level=1,4 do total+=C.RequiredXP(level) end
 s.Data.XP=total; assert(S.EnterMeadow(player))
 assert(player:GetAttribute("CurrentStage")=="SunnyMeadow" and (player.Character.HumanoidRootPart.Position-Vector3.new(230,5,53)).Magnitude<6)
end)
check("Meadow food discovery credits each unique seed once",function()
 s.Data.MeadowSeeds={}; s.Data.MeadowDefeats=0; s.Data.MeadowComplete=false
 for i=1,6 do
  local id="Meadow_"..i; local food=S.Foods[id]; move(food.Position); s.FeedAt=0
  assert(S.Feed(player,id),id)
 end
 local count=0; for _ in s.Data.MeadowSeeds do count+=1 end
 assert(count==6,"Expected six seed discoveries")
 local before=s.Data.Wins; assert(not S.CheckMeadow(player) and s.Data.Wins==before,"Seeds alone completed stage")
end)
check("Brambleling takes authoritative ability damage and resolves",function()
 local enemy=S.MeadowEnemies[1]; enemy.Health=65; enemy.Dead=false; enemy.Contributors={}; enemy.Model:SetAttribute("Health",65)
 local before=s.Data.MeadowDefeats; s.Data.Mutation="Emberling"; s.Data.Mutations.Emberling=true
 move(enemy.Position+Vector3.new(0,0,-7)); s.AbilityAt=0
 assert(S.Ability(player)); assert(enemy.Health<65,"No ability damage")
 assert(not S.Ability(player),"Cooldown bypass")
 s.AbilityAt=0; assert(S.Ability(player)); assert(enemy.Dead and s.Data.MeadowDefeats==before+1)
end)
check("Two enemy defeats grant exactly one stage reward",function()
 local enemy=S.MeadowEnemies[2]; enemy.Health=65; enemy.Dead=false; enemy.Contributors={}; enemy.Model:SetAttribute("Health",65)
 local coins=s.Data.Coins; local wins=s.Data.Wins
 move(enemy.Position+Vector3.new(0,0,-7)); s.AbilityAt=0; assert(S.Ability(player)); s.AbilityAt=0; assert(S.Ability(player))
 assert(s.Data.MeadowComplete and s.Data.Wins==wins+1 and s.Data.PetUnlocked and player:GetAttribute("PetUnlocked") and s.Data.GuardianUnlocked and player:GetAttribute("GuardianUnlocked"),"Stage, pet or guardian not awarded")
 assert(s.Data.Coins==coins+18+150,"Incorrect completion rewards")
 assert(not S.CheckMeadow(player) and s.Data.Wins==wins+1,"Duplicate completion reward")
end)
check("Thornheart grants server-owned damage and visibility toggles",function()
 local enemy=S.MeadowEnemies[1]; enemy.Health=65; enemy.Dead=false; enemy.Contributors={}; enemy.Model:SetAttribute("Health",65)
 move(enemy.Position+Vector3.new(0,0,-7))
 assert(S.StageHit(player,C.MutationById.Emberling) and enemy.Health==22,"Guardian bonus should make Fire hit 43")
 local before=s.Data.Settings.ShowGuardians
 S.Handle(player,"Setting","ShowGuardians")
 assert(s.Data.Settings.ShowGuardians~=before,"Visibility did not toggle")
 S.Handle(player,"Setting","ShowGuardians")
 assert(s.Data.Settings.ShowGuardians==before,"Visibility setting did not restore")
end)
check("Out-of-bounds recovery returns to meadow checkpoint",function()
 move(Vector3.new(230,-25,30)); task.wait(.8)
 local r=player.Character.HumanoidRootPart
 assert((r.Position-Vector3.new(230,6,53)).Magnitude<10,"Wrong checkpoint: "..tostring(r.Position))
end)
check("Returning to village removes stage access state",function()
 move(Vector3.new(230,5,65)); local prompt=workspace.MeadowReturn:FindFirstChildOfClass("ProximityPrompt")
 assert(prompt and prompt.Enabled,"Return portal missing")
 assert(S.ReturnMeadow(player)); assert(player:GetAttribute("CurrentStage")=="SnackVillage")
 assert((player.Character.HumanoidRootPart.Position-Vector3.new(0,5,57)).Magnitude<6)
end)
report.Stage={Seeds=6,Defeats=s.Data.MeadowDefeats,Wins=s.Data.Wins,Complete=s.Data.MeadowComplete}
local result=Instance.new("StringValue"); result.Name="MeadowQAResult"; result.Value=Http:JSONEncode(report); result.Parent=workspace
print("FEEDIT_MEADOW_QA "..result.Value)
