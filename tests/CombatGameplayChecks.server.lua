-- Private Studio integration test. Execute in Play Server; do not publish.
assert(game:GetService("RunService"):IsStudio())
local S=require(game.ServerScriptService.Services.GameService)
local B=require(game.ServerScriptService.Services.BossEncounter)
local player=game.Players:GetPlayers()[1]
assert(player and S.Players[player],"Player profile missing")
local s=S.Players[player]
local boss=S.Boss
local report={Passed={},Failed={}}
local function check(name,callback)
 local ok,err=pcall(callback)
 table.insert(ok and report.Passed or report.Failed,ok and name or name..": "..tostring(err))
end
local function position()
 local at=boss.Home+Vector3.new(0,0,-8)
 player.Character:PivotTo(CFrame.lookAt(at,boss.Home))
 player.Character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero
 boss.NextAttack=os.clock()+60
end
local function prepare(mutation)
 B.Reset(boss,os.clock())
 s.Data.XP=1800; s.Data.Mutation=mutation; s.Data.Mutations[mutation]=true
 s.CombatAt={}; s.UltimateCharge=0
 position()
end
check("Invalid slot and dead player are rejected",function()
 prepare("Sproutkin")
 local health=boss.Health
 assert(not S.Combat(player,"Admin"))
 assert(boss.Health==health)
 local humanoid=player.Character.Humanoid
 humanoid.Health=0
 assert(not S.Combat(player,"M1"))
 assert(boss.Health==health)
 local old=player.Character
 local limit=os.clock()+10
 repeat task.wait(.2) until player.Character~=old or os.clock()>limit
 assert(player.Character~=old,"Respawn did not occur")
end)
check("Primary hit and cooldown are server authoritative",function()
 prepare("Sproutkin")
 local health=boss.Health
 assert(S.Combat(player,"M1"))
 assert(boss.Health<health,"Primary attack missed valid target")
 local after=boss.Health
 assert(not S.Combat(player,"M1"),"Cooldown did not reject duplicate")
 assert(boss.Health==after,"Duplicate dealt damage")
 assert(s.UltimateCharge==8,"Hit should build charge once")
end)
check("Level and mutation gates reject locked abilities",function()
 prepare("Sproutkin")
 local health=boss.Health
 s.Data.XP=0
 assert(not S.Combat(player,"E"),"E activated below level two")
 assert(boss.Health==health and not s.CombatAt.E)
 s.Data.XP=1800
 s.Data.Mutations.Sproutkin=nil
 assert(not S.Combat(player,"R"),"Undiscovered form activated R")
 assert(boss.Health==health and not s.CombatAt.R)
 s.Data.Mutations.Sproutkin=true
end)
check("Nature, Fire and Electric abilities deal distinct damage",function()
 local damage={}
 for _,mutation in {"Sproutkin","Emberling","Voltbit"} do
  prepare(mutation)
  local before=boss.Health
  assert(S.Combat(player,"E"),mutation.." E failed")
  damage[mutation]=before-boss.Health
  assert(damage[mutation]>0,mutation.." E did not hit")
 end
 assert(damage.Sproutkin~=damage.Emberling and damage.Emberling~=damage.Voltbit)
end)
check("Ultimate charge, delayed impact and replay protection",function()
 prepare("Sproutkin")
 local before=boss.Health
 assert(not S.Combat(player,"F"),"Uncharged ultimate activated")
 assert(boss.Health==before)
 s.UltimateCharge=100
 assert(S.Combat(player,"F"),"Charged ultimate failed")
 assert(s.UltimateCharge==0,"Charge was not consumed")
 assert(not S.Combat(player,"F"),"Ultimate replay was accepted")
 task.wait(.7)
 assert(boss.Health<before,"Delayed ultimate did not damage boss")
end)
check("Death during ultimate prevents delayed damage and reward",function()
 prepare("Sproutkin")
 s.UltimateCharge=100
 local health=boss.Health
 local coins=s.Data.Coins
 assert(S.Combat(player,"F"))
 player.Character.Humanoid.Health=0
 task.wait(.7)
 assert(boss.Health==health and s.Data.Coins==coins,"Dead caster received delayed combat outcome")
 local old=player.Character
 local limit=os.clock()+10
 repeat task.wait(.2) until player.Character~=old or os.clock()>limit
 assert(player.Character~=old,"Respawn did not occur")
end)
B.Reset(boss,os.clock())
player.Character:PivotTo(CFrame.new(0,6,57))
local result=Instance.new("StringValue"); result.Name="CombatQAResult"; result.Value=game.HttpService:JSONEncode(report); result.Parent=workspace
print("FEEDIT_COMBAT_QA "..result.Value)
