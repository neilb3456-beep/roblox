-- Run only in a fresh isolated Play server. No test remotes or production time overrides.
assert(game:GetService("RunService"):IsStudio())
local S=require(game.ServerScriptService.Services.GameService)
local B=require(game.ServerScriptService.Services.BossEncounter)
local C=require(game.ReplicatedStorage.Shared.GameConfig)
local player=game.Players:GetPlayers()[1]
local boss=S.Boss
local report={Passed={},Failed={}}
local function check(name,fn)
 local ok,err=pcall(fn)
 table.insert(ok and report.Passed or report.Failed,ok and name or name.." "..tostring(err))
end
local anchor=boss.NextWorld-900
local function tickAt(relative)
 B.Advance(boss,anchor+relative,os.clock())
 return boss.Model:GetAttribute("WorldState")
end
check("900s production interval and locked early join",function()
 assert(C.WorldBoss.Interval==900 and not S.Travel(player,"WorldBoss"))
 assert(tickAt(839)=="Inactive" and tickAt(840)=="Announced")
 assert(tickAt(885)=="Preparing" and not S.Travel(player,"WorldBoss"))
end)
check("Beginner fight promotes without losing credit",function()
 boss.Contributors[player]=37; boss.Health-=37
 assert(tickAt(901)=="Active" and boss.WorldEnd==anchor+1080)
 assert(boss.Contributors[player]==37 and boss.Health==C.WorldBoss.MaxHealth-37)
 assert(boss.NextWorld==anchor+1800)
end)
check("Authoritative join and repeated join cooldown",function()
 assert(S.Travel(player,"WorldBoss"))
 assert((player.Character:GetPivot().Position-boss.Home).Magnitude<20)
 assert(not S.Travel(player,"WorldBoss"))
end)
check("Hard expiry rejects late requests and never rewards",function()
 local coins=S.Players[player].Data.Coins
 assert(not B.CanJoin(boss,anchor+1080))
 assert(tickAt(1080)=="Cooldown" and not S.Travel(player,"WorldBoss"))
 assert(boss.Model:GetAttribute("WorldResult")=="Expired" and S.Players[player].Data.Coins==coins)
end)
check("Cleanup restores beginner and clears all damage",function()
 assert(tickAt(1110)=="Inactive" and not boss.Dead and not next(boss.Contributors))
 assert(boss.MaxHealth==C.BossHealth and boss.Health==boss.MaxHealth)
end)
check("Defeat does not advance, duplicate or reset next slot",function()
 assert(tickAt(1800)=="Active")
 boss.Dead=true; boss.Health=0
 assert(tickAt(1841)=="Cooldown" and boss.Model:GetAttribute("WorldResult")=="Defeated")
 assert(tickAt(1872)=="Inactive" and boss.NextWorld==anchor+2700)
end)
check("Delayed tick skips expired windows without drift",function()
 assert(tickAt(4900)=="Inactive" and boss.NextWorld==anchor+5400)
 assert(tickAt(5401)=="Active" and boss.WorldEnd==anchor+5580)
end)
local value=Instance.new("StringValue")
value.Name="WorldClockResult"; value.Value=game.HttpService:JSONEncode(report); value.Parent=workspace
