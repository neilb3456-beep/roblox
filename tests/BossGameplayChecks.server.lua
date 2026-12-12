-- Isolated local Studio test only. Never deploy to a published place.
assert(game:GetService("RunService"):IsStudio())
local S=require(game.ServerScriptService.Services.GameService)
local B=require(game.ServerScriptService.Services.BossEncounter)
local player=game.Players:GetPlayers()[1]
local report={Passed={},Failed={}}
local function check(name,fn)
 local ok,err=pcall(fn); table.insert(ok and report.Passed or report.Failed,ok and name or name..": "..tostring(err))
end
local function move(pos)
 player.Character:PivotTo(CFrame.new(pos)); player.Character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero
end
local boss=S.Boss
check("Boss pursues a living player in arena",function()
 B.Reset(boss,os.clock()); move(boss.Home+Vector3.new(-19,0,0)); local start=boss.Position
 task.wait(2); assert((boss.Position-start).Magnitude>3,"Boss stayed still")
end)
check("Boss telegraphs before authoritative damage",function()
 local h=player.Character:FindFirstChildOfClass("Humanoid"); h.Health=h.MaxHealth
 for _,x in player.Character:GetChildren() do if x:IsA("ForceField") then x:Destroy() end end
 move(boss.Position+Vector3.new(0,0,-7)); boss.NextAttack=0
 local deadline=os.clock()+4
 repeat task.wait(.05) until boss.Attack or os.clock()>deadline
 assert(boss.Attack and boss.Warning,"No visible warning")
 local before=h.Health; task.wait(.35); assert(h.Health>=before,"Hit before warning ended")
 task.wait(1.5); assert(h.Health<before,"No damage after slam")
end)
check("Leaving the telegraph avoids damage",function()
 boss.NextAttack=0; boss.RecoverUntil=0; move(boss.Position+Vector3.new(0,0,-7)); task.wait(.2)
 assert(boss.Attack,"Attack not prepared")
 move(boss.Home+Vector3.new(21,0,0)); local h=player.Character.Humanoid; local health=h.Health
 task.wait(1.7); assert(h.Health>=health,"Hit outside warning circle")
end)
check("Half health activates larger second-phase attack",function()
 boss.Health=boss.MaxHealth*.45; boss.Model:SetAttribute("Health",boss.Health); boss.NextAttack=0; boss.RecoverUntil=0
 move(boss.Position+Vector3.new(0,0,-7)); task.wait(.3)
 assert(boss.Phase==2 and boss.Attack and boss.Attack.Radius==13)
end)
check("Leaving arena cancels warning and resets encounter",function()
 move(Vector3.new(0,5,55)); task.wait(.3); assert(not boss.Attack and not boss.Warning)
 task.wait(8.2); assert(boss.Health==boss.MaxHealth and (boss.Position-boss.Home).Magnitude<.1)
end)
check("Encounter timeout resets without rewards",function()
 move(boss.Home+Vector3.new(-18,0,0)); boss.Started=os.clock()-181
 local coins=S.Players[player].Data.Coins; local recoveries=boss.Stats.Recoveries; task.wait(.3)
 assert(boss.Health==boss.MaxHealth and S.Players[player].Data.Coins==coins and boss.Stats.Recoveries>recoveries)
end)
check("Falling below island recovers to spawn",function()
 move(Vector3.new(0,-20,50)); task.wait(.8)
 assert(player.Character.HumanoidRootPart.Position.Y>0,"Fall recovery failed")
end)
check("Dead players cannot feed or use abilities",function()
 player.Character.Humanoid.Health=0; task.wait(.1)
 local xp=S.Players[player].Data.XP; assert(not S.Ability(player)); assert(not S.Feed(player,"Trail_1")); assert(S.Players[player].Data.XP==xp)
end)
check("Death respawns safely with session progress",function()
 local xp=S.Players[player].Data.XP; local old=player.Character
 local deadline=os.clock()+10
 repeat task.wait(.2) until (player.Character~=old and player.Character:FindFirstChild("HumanoidRootPart")) or os.clock()>deadline
 assert(player.Character~=old and player.Character.Humanoid.Health>0); assert(S.Players[player].Data.XP==xp)
 assert((player.Character.HumanoidRootPart.Position-Vector3.new(0,5,57)).Magnitude<15)
end)
report.Stats=boss.Stats
local result=Instance.new("StringValue"); result.Name="BossQAResult"; result.Value=game.HttpService:JSONEncode(report); result.Parent=workspace
print("FEEDIT_BOSS_QA "..result.Value)
