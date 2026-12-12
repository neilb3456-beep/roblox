-- Temporary Studio-only regression. Never include in the shipped place.
assert(game:GetService('RunService'):IsStudio())
local S=require(game.ServerScriptService.Services.GameService)
local B=require(game.ServerScriptService.Services.BossEncounter)
local p=game.Players:GetPlayers()[1]
local b=S.Boss
local report={Passed={},Failed={}}
local function check(name,fn)
 local ok,err=pcall(fn)
 table.insert(ok and report.Passed or report.Failed,ok and name or name..': '..tostring(err))
end
B.Reset(b,os.clock())
b.Health=b.MaxHealth*.15
p.Character:PivotTo(CFrame.new(b.Home+Vector3.new(0,0,-7)))
local h=p.Character.Humanoid
for _,v in p.Character:GetChildren() do if v:IsA('ForceField') then v:Destroy() end end
h.Health=h.MaxHealth
b.NextAttack=0
task.wait(.25)
local arm,head
for part,info in b.Limbs do if info.Kind=='Arm' then arm=part elseif info.Kind=='Head' then head=part end end
local before=arm and arm.CFrame
local health=h.Health
check('Phase three starts Ancient Rupture with longer warning',function()
 assert(b.Phase==3 and b.Attack and b.Attack.Radius==15)
 assert(b.Attack.ResolveAt-b.Attack.StartAt>=2)
 assert(b.Model:GetAttribute('AttackName')=='ANCIENT RUPTURE')
end)
task.wait(.7)
check('Generated arms articulate during anticipation',function()
 assert(arm and (arm.Position-before.Position).Magnitude>.2)
end)
check('Generated head is bound for independent motion',function() assert(head) end)
check('No damage during extended anticipation',function() assert(h.Health>=health) end)
task.wait(1.4)
check('Slam applies damage and records impact after telegraph',function()
 assert(h.Health<health)
 assert(b.Model:GetAttribute('LastImpactAt') and b.Stats.Attacks>0)
end)
B.Reset(b,os.clock())
p.Character:PivotTo(CFrame.new(0,5,57))
local out=Instance.new('StringValue');out.Name='BramblePhaseThreeQA';out.Value=game.HttpService:JSONEncode(report);out.Parent=workspace
print('FEEDIT_PHASE3_QA '..out.Value)
