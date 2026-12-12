local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local Run=game:GetService("RunService")
local Tween=game:GetService("TweenService")
local Debris=game:GetService("Debris")
local Tags=game:GetService("CollectionService")
local UIS=game:GetService("UserInputService")
local GuiService=game:GetService("GuiService")
local player=Players.LocalPlayer
local C=require(RS:WaitForChild("Shared"):WaitForChild("GameConfig"))
local Creature=require(RS.Shared.Creature)
local remotes=RS:WaitForChild("FeedItRemotes")
local action=remotes.Action
local function formatNumber(value)
 local raw=tostring(math.floor(value)); local grouped=raw:reverse():gsub("(%d%d%d)","%1,"):reverse()
 return grouped:sub(1,1)=="," and grouped:sub(2) or grouped
end
local gui=Instance.new("ScreenGui"); gui.Name="FeedItHUD"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=false; gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; gui.Parent=player:WaitForChild("PlayerGui")
local sheet=Instance.new("StyleSheet"); sheet.Name="SnackStyle"; sheet.Parent=gui
local function rule(selector,properties)
 local r=Instance.new("StyleRule"); r.Selector=selector; r:SetProperties(properties); r.Parent=sheet; return r
end
rule("Frame",{BorderSizePixel=0,BackgroundColor3=Color3.fromHex("FFF3DD")})
rule("TextLabel",{BackgroundTransparency=1,TextColor3=Color3.fromHex("3C3933"),Font=Enum.Font.GothamMedium,TextSize=15})
rule("TextButton",{BackgroundColor3=Color3.fromHex("F1D7A0"),TextColor3=Color3.fromHex("332E2D"),Font=Enum.Font.GothamBold,TextSize=15,BorderSizePixel=0,AutoButtonColor=false})
rule("TextButton:Hover",{BackgroundColor3=Color3.fromHex("FFE8B3")})
rule("TextButton:Press",{BackgroundColor3=Color3.fromHex("DDBD7E")})
rule(".Mint",{BackgroundColor3=Color3.fromHex("B5E3C7")})
rule(".Title",{Font=Enum.Font.FredokaOne,TextSize=27})
rule(".Small",{TextSize=12,TextColor3=Color3.fromHex("736956")})
rule(".Paper",{BackgroundColor3=Color3.fromHex("FFF3DD")})
local link=Instance.new("StyleLink"); link.StyleSheet=sheet; link.Parent=gui
local function obj(class,name,parent,size,pos,text,tag)
 local o=Instance.new(class); o.Name=name; o.Size=size; o.Position=pos; if text then o.Text=text end
 o.Parent=parent; if tag then Tags:AddTag(o,tag) end; return o
end
local function round(o,r)
 local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r or 16); c.Parent=o
end
local function outline(o)
 local s=Instance.new("UIStroke"); s.Color=Color3.fromHex("493B34"); s.Transparency=0; s.Thickness=2.5; s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; s.Parent=o
end
local function gradient(o,upper,lower)
 local g=Instance.new("UIGradient"); g.Color=ColorSequence.new(upper,lower); g.Rotation=90; g.Parent=o
 return g
end
local function label(name,parent,text,size,pos,tag)
 return obj("TextLabel",name,parent,size,pos,text,tag)
end
local function button(name,parent,text,size,pos,callback,tag)
 local b=obj("TextButton",name,parent,size,pos,text,tag); round(b,14); outline(b)
 local shine=obj("Frame","ButtonShine",b,UDim2.new(1,-18,0,2),UDim2.fromOffset(9,5)); shine.BackgroundColor3=Color3.new(1,1,1); shine.BackgroundTransparency=.35; round(shine,2)
 if callback then b.Activated:Connect(callback) end; return b
end
local status=obj("Frame","Status",gui,UDim2.new(.5,0,0,85),UDim2.fromOffset(12,12)); round(status,14); outline(status)
status.BackgroundColor3=Color3.fromHex("192F30")
local statusConstraint=Instance.new("UISizeConstraint"); statusConstraint.MinSize=Vector2.new(220,0); statusConstraint.MaxSize=Vector2.new(310,85); statusConstraint.Parent=status
local portrait=Instance.new("ViewportFrame"); portrait.Name="MonsterPortrait"; portrait.Size=UDim2.fromOffset(61,61); portrait.Position=UDim2.fromOffset(9,10); portrait.BackgroundColor3=Color3.fromHex("47606B"); portrait.Ambient=Color3.fromRGB(190,198,219); portrait.LightColor=Color3.fromRGB(255,229,184); portrait.Parent=status; round(portrait,11)
local portraitRim=Instance.new("UIStroke"); portraitRim.Color=Color3.fromHex("E7C47D"); portraitRim.Thickness=2; portraitRim.Parent=portrait
local portraitCamera=Instance.new("Camera"); portraitCamera.FieldOfView=38; portraitCamera.CFrame=CFrame.lookAt(Vector3.new(1.4,.4,-6.2),Vector3.zero); portraitCamera.Parent=portrait; portrait.CurrentCamera=portraitCamera
local portraitModel=Creature.Create("Mochi"); portraitModel.Parent=portrait
local portraitMutation="Mochi"
local logo=label("Logo",status,"FEED IT!",UDim2.new(1,-150,0,23),UDim2.fromOffset(79,5),"Title"); logo.TextXAlignment=Enum.TextXAlignment.Left; logo.TextSize=20; logo.TextColor3=Color3.fromHex("FFE8A7")
logo.TextStrokeColor3=Color3.fromHex("65442F"); logo.TextStrokeTransparency=.16
local levelPlate=obj("Frame","LevelPlate",status,UDim2.fromOffset(57,23),UDim2.new(1,-64,0,6)); levelPlate.BackgroundColor3=Color3.fromHex("D9A652"); round(levelPlate,7)
local levelLabel=label("Level",levelPlate,"LV. 1",UDim2.fromScale(1,1),UDim2.new()); levelLabel.Font=Enum.Font.GothamBold; levelLabel.TextSize=13; levelLabel.TextColor3=Color3.fromHex("382D25")
local mutationLabel=label("Mutation",status,"Mochi",UDim2.new(1,-87,0,18),UDim2.fromOffset(79,29)); mutationLabel.TextXAlignment=Enum.TextXAlignment.Left; mutationLabel.Font=Enum.Font.GothamBold; mutationLabel.TextSize=12; mutationLabel.TextColor3=Color3.fromHex("F7F2E5")
local xpBack=obj("Frame","XPTrack",status,UDim2.new(1,-88,0,7),UDim2.fromOffset(79,50)); xpBack.BackgroundColor3=Color3.fromHex("172B32"); round(xpBack,8)
local xpFill=obj("Frame","XPFill",xpBack,UDim2.fromScale(0,1),UDim2.new()); xpFill.BackgroundColor3=Color3.fromHex("8DDB99"); round(xpFill,8); gradient(xpFill,Color3.fromHex("B8EB99"),Color3.fromHex("58BA9A"))
local xpLabel=label("XP",status,"0 / 48 XP",UDim2.new(1,-88,0,17),UDim2.fromOffset(79,62),"Small"); xpLabel.TextXAlignment=Enum.TextXAlignment.Left; xpLabel.TextColor3=Color3.fromHex("D7E7DF")
local xpGain=label("XPGain",status,"",UDim2.fromOffset(64,17),UDim2.new(1,-72,0,62),"Small"); xpGain.Font=Enum.Font.FredokaOne; xpGain.TextColor3=Color3.fromHex("A4E6B7"); xpGain.Visible=false
local currency=obj("Frame","Currency",gui,UDim2.new(.30,0,0,45),UDim2.new(1,-12,0,12)); currency.AnchorPoint=Vector2.new(1,0); round(currency,12); outline(currency); currency.BackgroundColor3=Color3.fromHex("4A392C")
local currencyConstraint=Instance.new("UISizeConstraint"); currencyConstraint.MaxSize=Vector2.new(150,45); currencyConstraint.Parent=currency
local coinIcon=obj("Frame","CrumbCoin",currency,UDim2.fromOffset(27,27),UDim2.fromOffset(9,9)); coinIcon.BackgroundColor3=Color3.fromHex("E9B950"); round(coinIcon,15); gradient(coinIcon,Color3.fromHex("FFF0A6"),Color3.fromHex("D49435"))
local coinEdge=Instance.new("UIStroke"); coinEdge.Color=Color3.fromHex("8E603D"); coinEdge.Thickness=2.5; coinEdge.Parent=coinIcon
local coinInner=obj("Frame","CrumbRing",coinIcon,UDim2.fromOffset(17,17),UDim2.fromOffset(5,5)); coinInner.BackgroundColor3=Color3.fromHex("FFE7A0"); round(coinInner,10)
local seedMark=obj("Frame","SeedMark",coinInner,UDim2.fromOffset(6,11),UDim2.fromOffset(6,3)); seedMark.BackgroundColor3=Color3.fromHex("B67B49"); seedMark.Rotation=26; round(seedMark,5)
local coinLabel=label("Crumbs",currency,"0",UDim2.new(1,-47,1,0),UDim2.fromOffset(43,0)); coinLabel.Font=Enum.Font.FredokaOne; coinLabel.TextXAlignment=Enum.TextXAlignment.Left; coinLabel.TextColor3=Color3.fromHex("FFF1C2")
local displayedCoins=Instance.new("NumberValue"); displayedCoins.Value=0; displayedCoins.Parent=currency
displayedCoins.Changed:Connect(function(value) coinLabel.Text=formatNumber(value) end)
local coinTween=nil
local menuRow=obj("Frame","MenuRow",gui,UDim2.new(.30,0,0,42),UDim2.new(1,-12,0,74)); menuRow.AnchorPoint=Vector2.new(1,0); menuRow.BackgroundTransparency=1
menuRow.Visible=false
local menuConstraint=Instance.new("UISizeConstraint"); menuConstraint.MaxSize=Vector2.new(160,42); menuConstraint.Parent=menuRow
local nav=obj("Frame","Navigation",gui,UDim2.fromOffset(132,268),UDim2.fromOffset(12,111)); nav.BackgroundTransparency=1
local navToggle=button("NavigationToggle",gui,"MENU",UDim2.fromOffset(70,36),UDim2.fromOffset(12,108)); navToggle.Visible=false; navToggle.BackgroundColor3=Color3.fromHex("2B6C6D"); navToggle.TextColor3=Color3.fromHex("FFFFFF")
local refreshNav
local objective=obj("Frame","ObjectiveCard",gui,UDim2.new(.31,0,0,52),UDim2.new(.5,0,0,12)); objective.AnchorPoint=Vector2.new(.5,0); objective.BackgroundColor3=Color3.fromHex("192F30"); round(objective,11); outline(objective)
local objectiveC=Instance.new("UISizeConstraint"); objectiveC.MaxSize=Vector2.new(320,52); objectiveC.Parent=objective
local objectiveStripe=obj("Frame","ObjectiveStripe",objective,UDim2.fromOffset(5,34),UDim2.fromOffset(9,8)); objectiveStripe.BackgroundColor3=Color3.fromHex("EFC467"); round(objectiveStripe,4)
local region=label("Region",objective,"DRAGONHAVEN  /  AETHERWILD",UDim2.new(1,-33,0,17),UDim2.fromOffset(23,3),"Small"); region.Font=Enum.Font.GothamBold; region.TextXAlignment=Enum.TextXAlignment.Left; region.TextColor3=Color3.fromHex("F3D488")
local hint=label("Hint",objective,"A hungry friend found you. Feed it 4 snacks of one element.",UDim2.new(1,-33,0,29),UDim2.fromOffset(23,19)); hint.Font=Enum.Font.GothamBold; hint.TextSize=12; hint.TextXAlignment=Enum.TextXAlignment.Left; hint.TextWrapped=true; hint.TextColor3=Color3.fromHex("F8F4E9")
local toast=label("Toast",gui,"",UDim2.new(.85,0,0,58),UDim2.new(.5,0,.55,0),"Title"); toast.AnchorPoint=Vector2.new(.5,.5); toast.TextWrapped=true; toast.Visible=false
local footer=obj("Frame","ActionDeck",gui,UDim2.new(.62,0,0,58),UDim2.new(.5,0,1,-16)); footer.AnchorPoint=Vector2.new(.5,1); footer.BackgroundTransparency=1
local footerC=Instance.new("UISizeConstraint"); footerC.MinSize=Vector2.new(280,0); footerC.MaxSize=Vector2.new(350,58); footerC.Parent=footer
local feedButton=button("Feed",footer,"FEED  [E]",UDim2.new(.5,-5,0,44),UDim2.fromOffset(0,0),nil,"Mint"); feedButton.BackgroundColor3=Color3.fromHex("55C29E"); feedButton.TextColor3=Color3.fromHex("183D3D")
local abilityButton=button("Ability",footer,"EVOLVE FIRST  [Q]",UDim2.new(.5,-5,0,44),UDim2.new(.5,5,0,0)); abilityButton.BackgroundColor3=Color3.fromHex("E2AF60"); abilityButton.TextColor3=Color3.fromHex("3E2C24")
local targetLabel=label("Target",footer,"Approach a snack",UDim2.new(1,0,0,14),UDim2.fromOffset(0,45),"Small"); targetLabel.TextXAlignment=Enum.TextXAlignment.Center; targetLabel.TextColor3=Color3.fromHex("FFFFFF"); targetLabel.TextStrokeColor3=Color3.fromHex("32283E"); targetLabel.TextStrokeTransparency=.12
-- Four game actions remain visible while leaving the middle of the screen open.
-- The server owns damage, cooldowns and ultimate charge; these are display controls.
local combatBar=obj("Frame","CombatBar",gui,UDim2.fromOffset(312,66),UDim2.new(.5,0,1,-84)); combatBar.AnchorPoint=Vector2.new(.5,1); combatBar.BackgroundTransparency=1
local combatButtons={}
local familyInk={Nature=Color3.fromHex("9DE4A8"),Fire=Color3.fromHex("FFB275"),Electric=Color3.fromHex("A7DCF2")}
for index,slot in {"M1","E","R","F"} do
 local card=button("Combat"..slot,combatBar,"",UDim2.fromOffset(70,62),UDim2.fromOffset(4+(index-1)*78,0))
 card.BackgroundColor3=Color3.fromHex("2C4144"); round(card,10)
 local mark=obj("Frame","Icon",card,UDim2.fromOffset(24,24),UDim2.fromOffset(23,6)); mark.BackgroundTransparency=1
 local function strokePart(name,size,pos,angle)
  local piece=obj("Frame",name,mark,size,pos); piece.BackgroundColor3=Color3.fromHex("9DE4A8"); piece.Rotation=angle or 0; round(piece,4); return piece
 end
 if slot=="M1" then
  for claw=0,2 do strokePart("Claw"..claw,UDim2.fromOffset(4,18),UDim2.fromOffset(5+claw*7,2),-24) end
 elseif slot=="E" then
  strokePart("Leaf",UDim2.fromOffset(15,19),UDim2.fromOffset(5,1),38)
  strokePart("Stem",UDim2.fromOffset(3,15),UDim2.fromOffset(13,10),-30)
 elseif slot=="R" then
  strokePart("BoltTop",UDim2.fromOffset(6,15),UDim2.fromOffset(8,1),25)
  strokePart("BoltBottom",UDim2.fromOffset(6,15),UDim2.fromOffset(13,10),25)
 else
  strokePart("Core",UDim2.fromOffset(13,13),UDim2.fromOffset(6,6),45)
  for ray=0,3 do strokePart("Ray"..ray,UDim2.fromOffset(3,7),UDim2.fromOffset(10,ray<2 and -1 or 18),ray*45) end
 end
 local title=label("ActionName",card,slot=="M1" and "BITE" or slot=="F" and "ULT" or "SKILL",UDim2.new(1,-6,0,17),UDim2.fromOffset(3,35)); title.Font=Enum.Font.GothamBold; title.TextSize=10; title.TextColor3=Color3.fromHex("F9F2DD")
 local key=label("Binding",card,slot,UDim2.fromOffset(20,13),UDim2.new(1,-23,0,1)); key.Font=Enum.Font.GothamBold; key.TextSize=9; key.TextColor3=Color3.fromHex("F4D69A")
 local chargeBack=obj("Frame","ChargeTrack",card,UDim2.new(1,-12,0,4),UDim2.fromOffset(6,55)); chargeBack.BackgroundColor3=Color3.fromHex("172A2B"); round(chargeBack,3); chargeBack.Visible=slot=="F"
 local chargeFill=obj("Frame","ChargeFill",chargeBack,UDim2.fromScale(0,1),UDim2.new()); chargeFill.BackgroundColor3=Color3.fromHex("F5D477"); round(chargeFill,3)
 local veil=obj("Frame","CooldownVeil",card,UDim2.fromScale(1,1),UDim2.new()); veil.BackgroundColor3=Color3.fromHex("14252B"); veil.BackgroundTransparency=.36; veil.Visible=true; round(veil,10)
 local timer=label("CooldownText",veil,"LOCKED",UDim2.fromScale(1,.62),UDim2.new()); timer.Font=Enum.Font.GothamBold; timer.TextSize=10; timer.TextColor3=Color3.fromHex("FFF2D0")
 combatButtons[slot]={Button=card,Icon=mark,Title=title,Key=key,Veil=veil,Timer=timer,Charge=chargeFill}
end
local modal=obj("Frame","Journal",gui,UDim2.new(.88,0,.72,0),UDim2.fromScale(.5,.52)); modal.AnchorPoint=Vector2.new(.5,.5); round(modal,24); outline(modal); modal.Visible=false; modal.ZIndex=10
local touchControlsBeforeMenu=GuiService.TouchControlsEnabled
local modalC=Instance.new("UISizeConstraint"); modalC.MaxSize=Vector2.new(720,600); modalC.Parent=modal
local modalTitle=label("Heading",modal,"FIELD NOTES",UDim2.new(1,-80,0,45),UDim2.fromOffset(22,14),"Title"); modalTitle.TextXAlignment=Enum.TextXAlignment.Left
local function closeMenu()
 modal.Visible=false; status.Visible=true; currency.Visible=true; footer.Visible=true; combatBar.Visible=true; objective.Visible=true
 GuiService.TouchControlsEnabled=touchControlsBeforeMenu
 if refreshNav then refreshNav() end
end
button("Close",modal,"X",UDim2.fromOffset(40,40),UDim2.new(1,-54,0,14),closeMenu)
local tabs=obj("Frame","Tabs",modal,UDim2.new(1,-40,0,38),UDim2.fromOffset(20,68)); tabs.BackgroundTransparency=1
local list=obj("ScrollingFrame","Entries",modal,UDim2.new(1,-40,1,-126),UDim2.fromOffset(20,116)); list.BackgroundTransparency=1; list.BorderSizePixel=0; list.ScrollBarThickness=4; list.AutomaticCanvasSize=Enum.AutomaticSize.Y; list.CanvasSize=UDim2.new()
local layout=nil
local data=nil; local activeTab="Mutations"; local nearest=nil; local toastVersion=0
local combatReady={}; local ultimateCharge=0; local combatFamily="Nature"; local combatLevel=1
-- Only appears near the arena. Server attributes supply health, phase and contribution.
local join=button("JoinWorld",gui,"",UDim2.fromOffset(238,38),UDim2.new(1,-12,0,70),function()
 action:FireServer("Travel","WorldBoss")
end)
join.AnchorPoint=Vector2.new(1,0); join.Visible=false; join.TextSize=12
join.TextColor3=Color3.fromHex("FFEBC1")
join.TextScaled=true
local joinText=Instance.new("UITextSizeConstraint"); joinText.MaxTextSize=12; joinText.Parent=join
local bossPanel=obj("Frame","BossPanel",gui,UDim2.new(.43,0,0,88),UDim2.new(.5,0,0,12)); bossPanel.AnchorPoint=Vector2.new(.5,0); bossPanel.Visible=false; round(bossPanel,12); outline(bossPanel)
for _,panel in {currency,status,objective,join,bossPanel} do panel.UIStroke.Color=Color3.fromHex("C89C51"); panel.UIStroke.Thickness=2 end
local bossPanelLimit=Instance.new("UISizeConstraint"); bossPanelLimit.MaxSize=Vector2.new(400,88); bossPanelLimit.Parent=bossPanel
local bossTitle=label("BossTitle",bossPanel,"BRAMBLE GOLEM",UDim2.new(1,-16,0,24),UDim2.fromOffset(8,3)); bossTitle.Font=Enum.Font.FredokaOne
local bossTrack=obj("Frame","BossTrack",bossPanel,UDim2.new(1,-24,0,13),UDim2.fromOffset(12,31)); bossTrack.BackgroundColor3=Color3.fromHex("483C4C"); round(bossTrack,6)
local bossFill=obj("Frame","BossFill",bossTrack,UDim2.fromScale(1,1),UDim2.new()); bossFill.BackgroundColor3=Color3.fromHex("80B679"); round(bossFill,6)
local bossDetail=label("BossDetail",bossPanel,"",UDim2.new(1,-12,0,17),UDim2.fromOffset(6,46),"Small")
local bossWarning=label("BossWarning",bossPanel,"",UDim2.new(1,-12,0,20),UDim2.fromOffset(6,65)); bossWarning.Font=Enum.Font.GothamBold
local function notify(text)
 toastVersion+=1; local n=toastVersion; toast.Text=text; toast.Visible=true; toast.TextTransparency=0
 task.delay(2.8,function() if n==toastVersion then Tween:Create(toast,TweenInfo.new(.4),{TextTransparency=1}):Play(); task.delay(.4,function() if n==toastVersion then toast.Visible=false end end) end end)
end
local function card(title,description,buttonText,onClick)
 local row=obj("Frame","Card",list,UDim2.new(1,-5,0,95),UDim2.new()); round(row,15); row.BackgroundColor3=Color3.fromHex("F1E7F1")
 local head=label("Name",row,title,UDim2.new(.7,-20,0,28),UDim2.fromOffset(14,10)); head.TextXAlignment=Enum.TextXAlignment.Left; head.Font=Enum.Font.GothamBold
 local desc=label("Description",row,description,UDim2.new(.72,-20,0,45),UDim2.fromOffset(14,40),"Small"); desc.TextXAlignment=Enum.TextXAlignment.Left; desc.TextWrapped=true
 if buttonText then button("Use",row,buttonText,UDim2.new(.26,-8,0,40),UDim2.new(.74,0,0,27),onClick) end
 return row
end
local function refreshMenu()
 for _,ch in list:GetChildren() do if ch:IsA("GuiObject") then ch:Destroy() end end
 if layout then layout:Destroy() end
 if activeTab=="Mutations" then
  local grid=Instance.new("UIGridLayout"); grid.CellSize=UDim2.new(.5,-8,0,206); grid.CellPadding=UDim2.fromOffset(10,10); grid.SortOrder=Enum.SortOrder.LayoutOrder; layout=grid
 else
  local stack=Instance.new("UIListLayout"); stack.Padding=UDim.new(0,10); stack.SortOrder=Enum.SortOrder.LayoutOrder; layout=stack
 end
 layout.Parent=list
 if not data then return end
 modalTitle.Text=activeTab=="Settings" and "MAKE YOURSELF COMFY" or activeTab=="Shop" and "MOCHI'S WARDROBE" or activeTab=="Pets" and "LITTLE FRIENDS" or activeTab=="Quests" and "ADVENTURE BOARD" or activeTab=="Teleport" and "WAYFINDER" or "YOUR FIELD NOTES"
 if activeTab=="Mutations" then
  for index,m in C.Mutations do
   local recipe={}; for family,count in m.Recipe do table.insert(recipe,count.." "..family) end; table.sort(recipe)
   local unlocked=data.Mutations[m.Id]
   local row=obj("Frame","MutationCard_"..m.Id,list,UDim2.fromOffset(320,206),UDim2.new()); row.LayoutOrder=index; round(row,16)
   row.BackgroundColor3=Color3.fromHex("EDE5E8")
   local shadow=Instance.new("UIStroke"); shadow.Color=unlocked and m.Color or Color3.fromHex("70667B"); shadow.Thickness=3; shadow.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; shadow.Parent=row
   local preview=Instance.new("ViewportFrame"); preview.Name="CreaturePreview"; preview.Size=UDim2.fromOffset(112,112); preview.Position=UDim2.fromOffset(10,10); preview.BackgroundColor3=Color3.fromHex("302B41"); preview.Ambient=Color3.fromRGB(195,199,213); preview.LightColor=Color3.fromRGB(255,235,199); preview.Parent=row; round(preview,12)
   local model=Creature.Create(m.Id); model.Parent=preview
   if not unlocked then for _,part in model:GetDescendants() do if part:IsA("BasePart") then part.Color=Color3.fromHex("171426"); part.Material=Enum.Material.SmoothPlastic; if part:IsA("MeshPart") then part.TextureID="" end end end end
   local _,extent=model:GetBoundingBox(); local distance=math.max(extent.X,extent.Y,extent.Z)*1.55+1.2
   local camera=Instance.new("Camera"); camera.FieldOfView=39; camera.CFrame=CFrame.lookAt(Vector3.new(distance*.24,extent.Y*.08,-distance),Vector3.zero); camera.Parent=preview; preview.CurrentCamera=camera
   local families=0; for _ in m.Recipe do families+=1 end
   local rarity=label("Rarity",row,families>1 and "HYBRID" or "ELEMENTAL",UDim2.new(1,-142,0,20),UDim2.fromOffset(133,10),"Small"); rarity.TextXAlignment=Enum.TextXAlignment.Left; rarity.TextColor3=unlocked and Color3.fromHex("71538C") or Color3.fromHex("827C8A")
   local name=label("Name",row,unlocked and m.Name or "???",UDim2.new(1,-142,0,31),UDim2.fromOffset(133,31)); name.Font=Enum.Font.FredokaOne; name.TextSize=21; name.TextXAlignment=Enum.TextXAlignment.Left; name.TextTruncate=Enum.TextTruncate.AtEnd
   local clue=label("Requirement",row,table.concat(recipe," + "),UDim2.new(1,-143,0,44),UDim2.fromOffset(133,68),"Small"); clue.TextXAlignment=Enum.TextXAlignment.Left; clue.TextWrapped=true
   local abilityText=unlocked and m.Description or "Experiment with these foods to reveal it."
   local abilityInfo=label("Ability",row,abilityText,UDim2.new(1,-22,0,34),UDim2.fromOffset(11,130),"Small"); abilityInfo.TextXAlignment=Enum.TextXAlignment.Left; abilityInfo.TextWrapped=true
   if unlocked then
    local equip=button("Equip",row,data.Mutation==m.Id and "EQUIPPED" or "EQUIP CREATURE",UDim2.new(1,-20,0,32),UDim2.new(0,10,1,-40),function() action:FireServer("Equip",m.Id) end)
    equip.BackgroundColor3=data.Mutation==m.Id and Color3.fromHex("C3DDB9") or Color3.fromHex("F5D987")
   else
    local missing=label("Locked",row,"UNDISCOVERED",UDim2.new(1,-20,0,30),UDim2.new(0,10,1,-38),"Small"); missing.Font=Enum.Font.GothamBold
   end
  end
 elseif activeTab=="Foods" then
  for _,f in C.Foods do card((data.Foods[f.Id] and "FOUND  " or "SEEK  ")..f.Name,f.Family.." / Level "..f.Level.." / +"..f.XP.." XP / +"..f.Coins.." crumbs") end
 elseif activeTab=="Upgrades" then
  for _,key in {"Reach","Metabolism"} do
   local rank=data.Upgrades[key]; local cost=60*2^rank
   card(key.."  "..rank.." / 3",key=="Reach" and "Each rank adds 2 studs to your feeding reach." or "Each rank adds 10% XP from snacks.",rank>=3 and "MAX" or cost.." crumbs",function() action:FireServer("Upgrade",key) end)
  end
  card("Sunny Meadow adventure",data.MeadowComplete and "Cleared! +1 win earned. Cross the wooded path to replay." or data.Region and "Unlocked. Collect six seeds and defeat two Bramblelings." or "Reach level 5, then cross the path east of the village.")
  card("Pipseed companion",data.PetUnlocked and "Earned by clearing Sunny Meadow. Pipseed follows you wherever you explore." or "Clear Sunny Meadow to earn this little forest friend.")
  card("Thornheart guardian",data.GuardianUnlocked and "Earned in Sunny Meadow. Its root strikes add 8 damage to your ability hits." or "Clear Sunny Meadow to awaken the forest guardian.")
 elseif activeTab=="Settings" then
  for _,key in {"Muted","ReducedMotion","ReducedEffects","ShowPets","ShowGuardians"} do
   card(key,key=="Muted" and (Run:IsStudio() and "Studio study mode keeps this playtest silent." or "Toggle snack and discovery sounds.") or key=="ShowPets" and "Show earned companions in your view." or key=="ShowGuardians" and "Show awakened guardians in your view." or "Choose a gentler presentation.",data.Settings[key] and "ON" or "OFF",function() action:FireServer("Setting",key) end)
  end
  card("Progress",player:GetAttribute("SaveStatus")..". Studio profiles reset when the server stops.")
 elseif activeTab=="Shop" then
  for _,cosmetic in C.Cosmetics do card(cosmetic.Name,"Cosmetic preview planned. Purchases are disabled in this build.","Soon",function() notify("No purchases enabled") end) end
 elseif activeTab=="Pets" then
  card("Pipseed",data.PetUnlocked and "Earned in Sunny Meadow. Pipseed follows you and celebrates discoveries." or "Complete Sunny Meadow to earn Pipseed.")
  card("Thornheart",data.GuardianUnlocked and "Your guardian is awake. Root strikes add 8 damage to ability hits." or "Complete Sunny Meadow to awaken this forest guardian.")
 elseif activeTab=="Quests" then
  card("First discoveries","Feed four snacks of one family to discover its creature form. Mix families to find hybrids.")
  card("Sunny Meadow",data.MeadowComplete and "Complete. You earned a win, Pipseed and Thornheart." or "Reach level 5, collect six meadow seeds and defeat two Bramblelings.")
 elseif activeTab=="Teleport" then
  card("Dragonhaven","Your home is the central FEED IT! fountain. The wooded crossing leads east.","TRAVEL",function() closeMenu(); action:FireServer("Travel","Village") end)
  local unlocked=C.Progress(data.XP)>=5
  card("Sunny Meadow",unlocked and "Unlocked. Find six seeds and defeat two Bramblelings." or "Reach level 5 to unlock the meadow portal.",unlocked and "TRAVEL" or nil,unlocked and function() closeMenu(); action:FireServer("Travel","Meadow") end or nil)
 end
end
local function open(tab)
 if not modal.Visible then touchControlsBeforeMenu=GuiService.TouchControlsEnabled end
 activeTab=tab; refreshMenu(); modal.Visible=true
 status.Visible=false; currency.Visible=false; menuRow.Visible=false; nav.Visible=false; navToggle.Visible=false; footer.Visible=false; combatBar.Visible=false; objective.Visible=false; bossPanel.Visible=false
 GuiService.TouchControlsEnabled=false
end
local navColors={"713228","164C41","273B48","613532","57412B","214049","322C30"}
local function drawNavIcon(buttonObject,kind)
 local icon=obj("Frame","Icon",buttonObject,UDim2.fromOffset(27,27),UDim2.fromOffset(6,4)); icon.BackgroundColor3=Color3.fromHex("E9B961"); round(icon,15)
 local ink=Color3.fromHex("362325")
 local function shape(name,w,h,x,y,rot,roundness)
  local piece=obj("Frame",name,icon,UDim2.fromOffset(w,h),UDim2.fromOffset(x,y)); piece.BackgroundColor3=ink; piece.Rotation=rot or 0; if roundness then round(piece,roundness) end; return piece
 end
 if kind=="Shop" then
  shape("Counter",17,3,5,17); shape("Awning",19,4,4,7); shape("Door",13,7,7,10); shape("Opening",6,6,10,11).BackgroundColor3=icon.BackgroundColor3
 elseif kind=="Mutations" then
  shape("GeneA",11,11,4,8,45,2); shape("GeneB",8,8,15,11,45,2)
 elseif kind=="Collection" then
  shape("PageBack",12,15,6,5,-12,2); shape("PageFront",12,15,10,8,5,2); shape("Page",8,11,12,10,5,1).BackgroundColor3=icon.BackgroundColor3
 elseif kind=="Pets" then
  shape("Paw",12,9,8,14,0,6); shape("ToeA",5,5,5,6,0,4); shape("ToeB",5,5,11,4,0,4); shape("ToeC",5,5,18,6,0,4)
 elseif kind=="Quests" then
  shape("Note",15,17,6,5,0,2); shape("LineA",8,2,9,9).BackgroundColor3=icon.BackgroundColor3; shape("LineB",7,2,9,14).BackgroundColor3=icon.BackgroundColor3
 elseif kind=="Teleport" then
  local ring=shape("Portal",17,17,5,5,0,10); local hole=obj("Frame","Core",ring,UDim2.fromOffset(9,9),UDim2.fromOffset(4,4)); hole.BackgroundColor3=Color3.fromHex("FFF4D8"); round(hole,8)
 elseif kind=="Settings" then
  shape("SpokeH",18,4,4,12); shape("SpokeV",4,18,11,5); shape("Cog",12,12,7,8,45,2); shape("Center",6,6,10,11,0,4).BackgroundColor3=icon.BackgroundColor3
 end
end
for i,item in {{"Shop","SHOP"},{"Mutations","MUTATE"},{"Collection","COLLECT"},{"Pets","PETS"},{"Quests","QUESTS"},{"Teleport","TRAVEL"},{"Settings","SETTINGS"}} do
 local tab,title=item[1],item[2]
 local b=button("Nav"..tab,nav,title,UDim2.fromOffset(132,34),UDim2.fromOffset(0,(i-1)*39),function() open(tab=="Collection" and "Foods" or tab) end)
 b.BackgroundColor3=Color3.fromHex(navColors[i]); b.TextColor3=Color3.fromHex("F9E6BD"); b.TextXAlignment=Enum.TextXAlignment.Right; b.TextSize=12
 local pad=Instance.new("UIPadding"); pad.PaddingRight=UDim.new(0,8); pad.Parent=b
 b.LayoutOrder=i-1
 drawNavIcon(b,tab)
 b.UIStroke.Color=Color3.fromHex("D3A655"); b.UIStroke.Thickness=1.5; b.ButtonShine.Visible=false
 b.MouseEnter:Connect(function() if gui.AbsoluteSize.Y>480 and not (data and data.Settings.ReducedMotion) then Tween:Create(b,TweenInfo.new(.12),{Position=UDim2.fromOffset(4,(i-1)*39)}):Play() end end)
 b.MouseLeave:Connect(function() if gui.AbsoluteSize.Y<=480 then return end; Tween:Create(b,TweenInfo.new(.12),{Position=UDim2.fromOffset(0,(i-1)*39)}):Play() end)
end
local navExpanded=false
local combatScale=Instance.new("UIScale"); combatScale.Parent=combatBar
local statusScale=Instance.new("UIScale"); statusScale.Parent=status
local navScale=Instance.new("UIScale"); navScale.Parent=nav
nav.ZIndex=6
refreshNav=function()
 local compactView=gui.AbsoluteSize.Y<500 or UIS.PreferredInput==Enum.PreferredInput.Touch
 local phone=gui.AbsoluteSize.Y<=480
 if modal.Visible then navExpanded=false end
 combatScale.Scale=phone and .74 or 1
 statusScale.Scale=phone and .82 or 1
 combatBar.Position=UDim2.new(.5,0,1,phone and -57 or -84)
 navScale.Scale=phone and math.min(.96,gui.AbsoluteSize.X/610) or 1
 navToggle.Position=UDim2.fromOffset(phone and 6 or 12,phone and 76 or 108)
 nav.Position=phone and UDim2.new(.5,-263*navScale.Scale,0,88) or UDim2.fromOffset(12,111)
 nav.Size=phone and UDim2.fromOffset(544,80) or UDim2.fromOffset(132,268)
 for _,v in nav:GetChildren() do
  if v:IsA("TextButton") then
   local index=v.LayoutOrder
   v.Position=phone and UDim2.fromOffset(index%4*136,math.floor(index/4)*40) or UDim2.fromOffset(0,index*39)
  end
 end
 navToggle.Visible=compactView and not modal.Visible
 nav.Visible=not modal.Visible and (not compactView or navExpanded)
end
navToggle.Activated:Connect(function() navExpanded=not navExpanded; refreshNav() end)
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(refreshNav)
UIS:GetPropertyChangedSignal("PreferredInput"):Connect(refreshNav)
refreshNav()
for i,tab in {"Mutations","Foods","Upgrades","Shop"} do
 button(tab,tabs,tab,UDim2.new(.25,-6,1,0),UDim2.new((i-1)*.25,0,0,0),function() open(tab) end)
end
button("Journal",menuRow,"Journal",UDim2.new(.58,-3,0,40),UDim2.new(),function() open("Mutations") end)
button("Settings",menuRow,"Prefs",UDim2.new(.42,-3,0,40),UDim2.new(.58,3,0,0),function() open("Settings") end)
-- Container-query styles keep short phone screens clear of thumb controls.
local compact=Instance.new("StyleQuery"); compact.Name="Compact"; compact:SetCondition("MaxSize",Vector2.new(10000,480)); compact.Parent=gui
local function responsive(o,props)
 local baseline={}; for key in props do
  baseline[key]=key=="TextSize" and (Tags:HasTag(o,"Title") and 27 or Tags:HasTag(o,"Small") and 12 or 15) or o[key]
  o:ResetPropertyToDefault(key)
 end
 rule("#"..o.Name,baseline); rule("@Compact >> #"..o.Name,props)
end
responsive(status,{Position=UDim2.fromOffset(6,5),Size=UDim2.new(.38,0,0,78)})
responsive(portrait,{Position=UDim2.fromOffset(6,7),Size=UDim2.fromOffset(56,56)})
responsive(status.Logo,{Position=UDim2.fromOffset(68,4),Size=UDim2.new(1,-130,0,22),TextSize=18})
responsive(levelPlate,{Position=UDim2.new(1,-60,0,4),Size=UDim2.fromOffset(53,22)})
responsive(levelLabel,{TextSize=12})
responsive(mutationLabel,{Position=UDim2.fromOffset(68,27),Size=UDim2.new(1,-76,0,18),TextSize=11})
responsive(xpBack,{Position=UDim2.fromOffset(68,50),Size=UDim2.new(1,-77,0,6)})
responsive(xpLabel,{Position=UDim2.fromOffset(68,59),Size=UDim2.new(1,-76,0,14),TextSize=9})
responsive(xpGain,{Position=UDim2.new(1,-72,0,59),Size=UDim2.fromOffset(64,14),TextSize=10})
responsive(currency,{Position=UDim2.new(1,-6,0,5),Size=UDim2.new(.18,0,0,36)})
responsive(coinIcon,{Position=UDim2.fromOffset(8,7),Size=UDim2.fromOffset(24,24)})
responsive(coinLabel,{Position=UDim2.fromOffset(38,0),Size=UDim2.new(1,-40,1,0),TextSize=13})
responsive(menuRow,{Position=UDim2.new(1,-12,0,60),Size=UDim2.new(.24,0,0,35)})
responsive(objective,{Position=UDim2.new(.565,0,0,5),Size=UDim2.new(.445,0,0,34)})
responsive(objectiveStripe,{Size=UDim2.fromOffset(4,22),Position=UDim2.fromOffset(7,6)})
responsive(region,{Visible=false})
responsive(hint,{Position=UDim2.fromOffset(17,3),Size=UDim2.new(1,-24,0,28),TextSize=11})
responsive(join,{Position=UDim2.new(1,-6,0,47),Size=UDim2.new(.28,0,0,33)})
responsive(bossPanel,{Position=UDim2.new(.20,6,0,5),Size=UDim2.new(.40,0,0,66)})
responsive(bossTitle,{Size=UDim2.new(1,-12,0,17),Position=UDim2.fromOffset(6,2),TextSize=13})
responsive(bossTrack,{Size=UDim2.new(1,-18,0,8),Position=UDim2.fromOffset(9,20)})
responsive(bossDetail,{Size=UDim2.new(1,-12,0,15),Position=UDim2.fromOffset(6,30),TextSize=10})
responsive(bossWarning,{Size=UDim2.new(1,-12,0,15),Position=UDim2.fromOffset(6,46),TextSize=10})
responsive(footer,{Size=UDim2.new(.5,0,0,53),Position=UDim2.new(.5,0,1,-1)})
responsive(feedButton,{Size=UDim2.new(.5,-5,0,38),Position=UDim2.fromOffset(0,0),TextSize=12})
responsive(abilityButton,{Size=UDim2.new(.5,-5,0,38),Position=UDim2.new(.5,5,0,0),TextSize=12})
responsive(targetLabel,{Position=UDim2.fromOffset(0,38),TextSize=10})
responsive(modal,{Size=UDim2.new(.88,0,.90,0)})
responsive(modalTitle,{TextSize=22})
local function feed() if nearest and not modal.Visible then action:FireServer("Feed",nearest.Name) else notify("Find a snack along the path") end end
local function ability() if not modal.Visible then action:FireServer("Ability") end end
local function combat(slot)
 if modal.Visible or not data then return end
 local info=C.CombatSlots and C.CombatSlots[slot]
 local required=info and info.Level or (slot=="M1" and 1 or slot=="E" and 2 or slot=="R" and 4 or 7)
 if combatLevel<required or (slot~="M1" and data.Mutation=="Mochi") then return end
 if slot=="F" and ultimateCharge<100 then return end
 if (combatReady[slot] or 0)>workspace:GetServerTimeNow() then return end
 action:FireServer("Combat",slot)
end
-- Native InputActions cover keyboard/gamepad; buttons remain directly accessible.
local inputs=Instance.new("InputContext"); inputs.Name="FeedItInput"; inputs.Priority=2100; inputs.Sink=false; inputs.Parent=gui
local function bind(name,key,pad,callback)
 local a=Instance.new("InputAction"); a.Name=name; a.Parent=inputs
 local k=Instance.new("InputBinding"); k.KeyCode=key; k.Parent=a
 local g=Instance.new("InputBinding"); g.KeyCode=pad; g.Parent=a
 a.Pressed:Connect(callback)
end
bind("Feed",Enum.KeyCode.X,Enum.KeyCode.ButtonX,feed); bind("Ability",Enum.KeyCode.Q,Enum.KeyCode.ButtonY,ability)
bind("CombatE",Enum.KeyCode.E,Enum.KeyCode.ButtonL1,function()
 if not data or data.Mutation=="Mochi" then feed() else combat("E") end
end)
local function primary()
 -- A mouse press on a GUI button is handled by that button's Activated event.
 local location=UIS:GetMouseLocation()
 for _,hit in player.PlayerGui:GetGuiObjectsAtPosition(location.X,location.Y) do
  if hit:IsA("GuiButton") then return end
 end
 combat("M1")
end
bind("CombatM1",Enum.KeyCode.MouseLeftButton,Enum.KeyCode.ButtonR1,primary)
bind("CombatR",Enum.KeyCode.R,Enum.KeyCode.ButtonR2,function() combat("R") end)
bind("CombatF",Enum.KeyCode.F,Enum.KeyCode.ButtonL2,function() combat("F") end)
for slot,item in combatButtons do item.Button.Activated:Connect(function() combat(slot) end) end
feedButton.Activated:Connect(feed); abilityButton.Activated:Connect(ability)
local combatNames={
 Nature={M1="THORN",E="VINES",R="ROOTS",F="AWAKEN"},
 Fire={M1="EMBER",E="WAVE",R="METEOR",F="INFERNO"},
 Electric={M1="SPARK",E="CHAIN",R="DASH",F="STORM"},
}
local combatKeys={M1={"M1","R1"},E={"E","L1"},R={"R","R2"},F={"F","L2"}}
local function refreshCombat()
 local now=workspace:GetServerTimeNow()
 local touch=UIS.PreferredInput==Enum.PreferredInput.Touch
 local pad=UIS.PreferredInput==Enum.PreferredInput.Gamepad
 local palette=familyInk[combatFamily] or familyInk.Nature
 local names=combatNames[combatFamily] or combatNames.Nature
 for slot,item in combatButtons do
  local info=C.CombatSlots and C.CombatSlots[slot]
  local required=info and info.Level or (slot=="M1" and 1 or slot=="E" and 2 or slot=="R" and 4 or 7)
  local remaining=math.max(0,math.ceil((combatReady[slot] or 0)-now))
  local locked=not data or combatLevel<required or (slot~="M1" and data.Mutation=="Mochi")
  local charging=slot=="F" and ultimateCharge<100
  item.Title.Text=names[slot]
  item.Title.ZIndex=3; item.Title.TextColor3=Color3.fromHex(locked and "D6C8B1" or "F9F2DD")
  item.Key.Text=touch and "" or pad and combatKeys[slot][2] or combatKeys[slot][1]
  item.Charge.Size=UDim2.fromScale(slot=="F" and ultimateCharge/100 or 0,1)
  item.Veil.Visible=locked or charging or remaining>0
  if locked then item.Timer.Text=combatLevel<required and ("LV "..required) or "MUTATE"
  elseif charging then item.Timer.Text=math.floor(ultimateCharge).."%"
  elseif remaining>0 then item.Timer.Text=remaining.."s" end
  local iconColor=slot=="M1" and Color3.fromHex("F5E7B4") or palette
  for _,piece in item.Icon:GetChildren() do if piece:IsA("Frame") then piece.BackgroundColor3=iconColor end end
  local border=item.Button:FindFirstChildWhichIsA("UIStroke")
  if border then border.Color=not item.Veil.Visible and palette or Color3.fromHex("493B34") end
 end
end
local abilityRemaining=0
remotes.State.OnClientEvent:Connect(function(snapshot)
 abilityRemaining=snapshot.AbilityReady or 0
 combatReady=snapshot.CombatReady or combatReady
 ultimateCharge=math.clamp(tonumber(snapshot.UltimateCharge) or 0,0,100)
 combatFamily=snapshot.CombatFamily or combatFamily
 combatLevel=snapshot.Level or combatLevel
 data=snapshot.Data
 levelLabel.Text="LV. "..snapshot.Level
 mutationLabel.Text=data.Mutation=="Mochi" and "Mochi • tiny, curious, hungry" or C.MutationById[data.Mutation].Name
 if data.Mutation~=portraitMutation then
  portraitModel:Destroy(); portraitModel=Creature.Create(data.Mutation); portraitModel.Parent=portrait; portraitMutation=data.Mutation
 end
 if coinTween then coinTween:Cancel() end
 coinTween=Tween:Create(displayedCoins,TweenInfo.new(.32,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Value=data.Coins}); coinTween:Play()
 xpLabel.Text=snapshot.CurrentXP.." / "..snapshot.RequiredXP.." XP  •  "..string.format("%.1fx",C.Growth(snapshot.Level))
 Tween:Create(xpFill,TweenInfo.new(.3),{Size=UDim2.fromScale(snapshot.CurrentXP/snapshot.RequiredXP,1)}):Play()
 if snapshot.Notice then notify(snapshot.Notice) end
 local count=0; for _ in data.Mutations do count+=1 end
 local seeds=0; for i=1,6 do if data.MeadowSeeds and data.MeadowSeeds["Meadow_"..i] then seeds+=1 end end
 if player:GetAttribute("CurrentStage")=="SunnyMeadow" then
  region.Text="SUNNY MEADOW  /  01"
  hint.Text=data.MeadowComplete and "Sunny Meadow clear! Return to Dragonhaven and challenge the Bramble Golem." or "Collect meadow seeds "..seeds.."/6 • Defeat Bramblelings "..(data.MeadowDefeats or 0).."/2"
 else
  region.Text="DRAGONHAVEN  /  AETHERWILD"
  hint.Text=count==0 and "Feed four snacks from one family to discover a mutation." or count<2 and "Try a second food family to discover a new form." or "Cross east to Sunny Meadow at level 5. Then face the Bramble Golem."
 end
 if modal.Visible then refreshMenu() end
 refreshCombat()
end)
-- A bounded, local visual companion for each nearby player; no pet physics or Humanoids.
local visuals=Instance.new("Folder"); visuals.Name="LocalMochis"; visuals.Parent=workspace
local pets={}; local accumulator=0; local scan=0; local foodMotion=0; local foodBases={}
local highlight=Instance.new("Highlight"); highlight.Name="SnackFocus"; highlight.FillTransparency=.7; highlight.OutlineColor=Color3.fromHex("FFF5CA"); highlight.FillColor=Color3.fromHex("C9EFB5"); highlight.Parent=gui
local audio=Instance.new("AudioPlayer"); audio.Name="SnackChime"; audio.Asset="rbxasset://sounds/electronicpingshort.wav"; audio.Volume=.18; audio.Parent=gui
local output=Instance.new("AudioDeviceOutput"); output.Parent=gui
local wire=Instance.new("Wire"); wire.SourceInstance=audio; wire.TargetInstance=output; wire.Parent=audio
local effectCount=0
local floatingCount=0
local function floatingNumber(pos,content,color)
 if floatingCount>=12 then return end
 local camera=workspace.CurrentCamera; if (camera.CFrame.Position-pos).Magnitude>85 then return end
 floatingCount+=1; task.delay(.9,function() floatingCount-=1 end)
 local anchor=Instance.new("Part"); anchor.Name="FloatingReward"; anchor.Size=Vector3.one*.2; anchor.Position=pos+Vector3.new(0,1.5,0)
 anchor.Transparency=1; anchor.Anchored=true; anchor.CanCollide=false; anchor.CanTouch=false; anchor.CanQuery=false; anchor.Parent=visuals
 local billboard=Instance.new("BillboardGui"); billboard.Size=UDim2.fromOffset(110,38); billboard.MaxDistance=85; billboard.AlwaysOnTop=true; billboard.Parent=anchor
 local label=Instance.new("TextLabel"); label.Size=UDim2.fromScale(1,1); label.BackgroundTransparency=1; label.Text=content
 label.Font=Enum.Font.FredokaOne; label.TextSize=25; label.TextColor3=color; label.TextStrokeColor3=Color3.fromHex("473548"); label.TextStrokeTransparency=.12; label.Parent=billboard
 if not (data and data.Settings.ReducedMotion) then Tween:Create(anchor,TweenInfo.new(.7,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Position=anchor.Position+Vector3.new(0,3,0)}):Play() end
 Tween:Create(label,TweenInfo.new(.75),{TextTransparency=1,TextStrokeTransparency=1}):Play(); Debris:AddItem(anchor,.8)
end
local function burst(pos,col,big)
 if data and data.Settings.ReducedEffects then return end
 if effectCount>=16 then return end
 local camera=workspace.CurrentCamera; if (camera.CFrame.Position-pos).Magnitude>110 then return end
 effectCount+=1; task.delay(.6,function() effectCount-=1 end)
 local ring=Instance.new("Part"); ring.Shape=Enum.PartType.Ball; ring.Size=Vector3.one; ring.Anchored=true; ring.CanCollide=false; ring.CanQuery=false; ring.CanTouch=false
 ring.Material=Enum.Material.Neon; ring.Color=col; ring.Transparency=.5; ring.Position=pos; ring.Parent=visuals
 Tween:Create(ring,TweenInfo.new(.5),{Size=Vector3.one*(big and 16 or 4),Transparency=1}):Play(); Debris:AddItem(ring,.55)
 local emitter=Instance.new("ParticleEmitter"); emitter.Texture="rbxasset://textures/particles/sparkles_main.dds"; emitter.Color=ColorSequence.new(col); emitter.Lifetime=NumberRange.new(.35,.65); emitter.Speed=NumberRange.new(3,7); emitter.SpreadAngle=Vector2.new(180,180); emitter.Rate=0; emitter.Parent=ring; emitter:Emit(big and 14 or 6)
end
local function combatVisual(event)
 if typeof(event.Position)~="Vector3" then return end
 local camera=workspace.CurrentCamera
 if (camera.CFrame.Position-event.Position).Magnitude>110 then return end
 local family=event.Family
 local color=familyInk[family] or familyInk.Nature
 local reduced=data and data.Settings.ReducedMotion
 if data and not data.Settings.Muted and not Run:IsStudio() then
  local anchor=Instance.new("Part"); anchor.Name="CombatSound"; anchor.Size=Vector3.one*.1; anchor.Transparency=1; anchor.Anchored=true; anchor.CanCollide=false; anchor.CanTouch=false; anchor.CanQuery=false; anchor.Position=event.Position; anchor.Parent=visuals
  local cue=Instance.new("Sound"); cue.SoundId="rbxasset://sounds/electronicpingshort.wav"; cue.Volume=event.Ultimate and .22 or .12; cue.PlaybackSpeed=(family=="Nature" and .82 or family=="Fire" and 1.08 or 1.3)*(event.Anticipation and .72 or 1); cue.RollOffMaxDistance=70; cue.Parent=anchor; cue:Play()
  Debris:AddItem(anchor,1)
 end
 if data and data.Settings.ReducedEffects then return end
 if event.Anticipation then
  if not reduced then burst(event.Position,color,true) end
  return
 end
 local targets=type(event.Targets)=="table" and event.Targets or {}
 for index=1,math.min(#targets,8) do
  local point=targets[index]
  if typeof(point)=="Vector3" then
   local piece=Instance.new("Part"); piece.Name="CombatImpact"; piece.Anchored=true; piece.CanCollide=false; piece.CanTouch=false; piece.CanQuery=false
   piece.Material=Enum.Material.Neon; piece.Color=color; piece.Transparency=.15
   if family=="Nature" then
    piece.Shape=Enum.PartType.Cylinder; piece.Size=Vector3.new(2.2,.65,.65); piece.CFrame=CFrame.new(point+Vector3.new(0,1,0))*CFrame.Angles(0,0,math.pi/2)
    piece.Parent=visuals; if not reduced then Tween:Create(piece,TweenInfo.new(.4),{Size=Vector3.new(event.Ultimate and 8 or 4,.15,.15),Transparency=1}):Play() end
   elseif family=="Electric" then
    local origin=event.Position+Vector3.new(0,2,0)
    local delta=point-origin; piece.Shape=Enum.PartType.Block; piece.Size=Vector3.new(event.Ultimate and .55 or .28,.28,delta.Magnitude)
    piece.CFrame=CFrame.lookAt(origin+delta*.5,point); piece.Parent=visuals
    if not reduced then Tween:Create(piece,TweenInfo.new(.28),{Transparency=1,Size=Vector3.new(.05,.05,delta.Magnitude)}):Play() end
   else
    piece.Shape=Enum.PartType.Ball; piece.Size=Vector3.one*(event.Ultimate and 3 or 1.1); piece.CFrame=CFrame.new(point+Vector3.new(0,1,0)); piece.Parent=visuals
    if not reduced then Tween:Create(piece,TweenInfo.new(.42),{Size=Vector3.one*(event.Ultimate and 13 or 4),Transparency=1}):Play() end
   end
   Debris:AddItem(piece,.5)
  end
 end
 if #targets==0 then burst(event.Position,color,event.Ultimate) end
end
-- Cosmetic arc follows the actual companion. The server already owns the claim.
local function flyingBite(event)
 if data and (data.Settings.ReducedMotion or data.Settings.ReducedEffects) then return end
 local folder=workspace:FindFirstChild("Edibles")
 local original=folder and event.Pickup and folder:FindFirstChild(event.Pickup)
 if not original or not pets[player] then return end
 local bite=original:Clone()
 bite.Name="FlyingBite"
 for _,piece in bite:GetDescendants() do
  if piece:IsA("ProximityPrompt") then piece:Destroy()
  elseif piece:IsA("BasePart") then
   piece.CanCollide=false; piece.CanTouch=false; piece.CanQuery=false
   piece.Anchored=true; piece.Transparency=0
  end
 end
 local base=bite:GetScale()
 bite.Parent=visuals
 Debris:AddItem(bite,.65)
 local start=os.clock()
 task.spawn(function()
  while bite.Parent do
   local pet=pets[player]
   local t=math.min(1,(os.clock()-start)/.34)
   if not pet or not pet.Frame or t>=1 or (data and data.Settings.ReducedMotion) then break end
   local mouth=pet.Frame.Position+pet.Frame.LookVector*.65+Vector3.new(0,.27,0)
   local arc=event.Position:Lerp(mouth,t)+Vector3.new(0,2.6*math.sin(math.pi*t),0)
   bite:ScaleTo(base*(1-.77*t*t))
   bite:PivotTo(CFrame.new(arc)*CFrame.Angles(0,t*3,t*2))
   Run.RenderStepped:Wait()
  end
  bite:Destroy()
 end)
end
remotes.Effect.OnClientEvent:Connect(function(kind,event)
 if kind=="ArenaArrival" then
  if not (data and data.Settings.ReducedMotion) then
   local cam=workspace.CurrentCamera
   local subject=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
   if cam and subject and cam.CameraType==Enum.CameraType.Custom then
    -- A RemoteEvent can beat replication of the server pivot. Wait for the
    -- actual landing, then align once without taking over camera controls.
    local deadline=os.clock()+.85
    repeat Run.RenderStepped:Wait()
    until not subject.Parent or (subject.Position-event.Landing).Magnitude<6 or os.clock()>=deadline
    if not subject.Parent or (subject.Position-event.Landing).Magnitude>=6 then return end
    local away=event.Landing-event.Focus
    local back=Vector3.new(away.X,0,away.Z).Unit
    local target=subject.Position+Vector3.new(0,1.7,0)
    if cam.CameraType~=Enum.CameraType.Custom or workspace.CurrentCamera~=cam then return end
    cam.CameraType=Enum.CameraType.Scriptable
    cam.Focus=CFrame.new(target)
    cam.CFrame=CFrame.lookAt(target+back*12+Vector3.new(0,4,0),target)
    -- Reset the default controller yaw across two render ticks at teleport.
    Run.RenderStepped:Wait(); Run.RenderStepped:Wait()
    if cam.CameraType==Enum.CameraType.Scriptable then cam.CameraType=Enum.CameraType.Custom end
   end
  end
  return
 end
 if kind=="Combat" then combatVisual(event) else burst(event.Position,event.Color,kind~="Eat") end
 if kind=="Eat" and event.UserId==player.UserId then
  xpGain.Text="+"..(event.XP or 0).." XP"; xpGain.TextTransparency=0; xpGain.Visible=true
  local visibleText=xpGain.Text
  task.delay(.7,function() if xpGain.Text==visibleText then Tween:Create(xpGain,TweenInfo.new(.3),{TextTransparency=1}):Play(); task.delay(.3,function() if xpGain.Text==visibleText then xpGain.Visible=false end end) end end)
  floatingNumber(event.Position,"+"..(event.XP or 0).." XP",event.Color)
  flyingBite(event)
 elseif kind=="BossHit" and event.Damage then floatingNumber(event.Position,"-"..event.Damage,event.Color) end
 if event.UserId==player.UserId then
  if data and not data.Settings.Muted and not Run:IsStudio() then audio:Play() end
  if event.Mutation then
   notify("NEW FORM\n"..C.MutationById[event.Mutation].Name)
   if not data.Settings.ReducedMotion then
    local cam=workspace.CurrentCamera; local old=cam.FieldOfView
    Tween:Create(cam,TweenInfo.new(.3),{FieldOfView=old-6}):Play()
    task.delay(.5,function() Tween:Create(cam,TweenInfo.new(.6),{FieldOfView=old}):Play() end)
   end
  end
 elseif kind=="BossHit" and event.Combo then notify("ELEMENT COMBO!") end
end)
local lastAbility=0
abilityButton.Activated:Connect(function() if data and C.MutationById[data.Mutation] then lastAbility=os.clock() end end)
Run.RenderStepped:Connect(function(dt)
 accumulator+=dt; scan+=dt; if accumulator<1/30 then return end; local step=accumulator; accumulator=0
 local now=os.clock(); local ownRoot=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
 foodMotion+=step
 if foodMotion>=.05 then
  foodMotion=0
  local reduced=data and data.Settings.ReducedMotion
  if reduced then
   for food,base in foodBases do if food.Parent then food:PivotTo(base) end end
   table.clear(foodBases)
  elseif ownRoot then
   local foods=workspace:FindFirstChild("Edibles")
   if foods then
    local animated=0
    for _,food in foods:GetChildren() do
     if animated>=24 then break end
     local main=food.PrimaryPart
     if food:GetAttribute("Available") and main and (main.Position-ownRoot.Position).Magnitude<55 then
      local base=foodBases[food]
      if not base then base=food:GetPivot(); foodBases[food]=base end
      local phase=base.Position.X*.37+base.Position.Z*.19
      food:PivotTo(base*CFrame.new(0,math.sin(now*2.4+phase)*.18,0)*CFrame.Angles(0,now*.55+phase,0))
      animated+=1
     end
    end
   end
  end
 end
 local rendered=0
 for _,other in Players:GetPlayers() do
  local r=other.Character and other.Character:FindFirstChild("HumanoidRootPart")
  if not r or (other~=player and rendered>=15) or (ownRoot and (r.Position-ownRoot.Position).Magnitude>120) then
   if pets[other] then pets[other].Model:Destroy(); if pets[other].Companion then pets[other].Companion:Destroy() end; if pets[other].Guardian then pets[other].Guardian:Destroy() end; pets[other]=nil end; continue
  end
  rendered+=1
  local mutation=other:GetAttribute("Mutation") or "Mochi"; local level=other:GetAttribute("FeedItLevel") or 1
  local pet=pets[other]
  if not pet or pet.Mutation~=mutation then
   if pet then pet.Model:Destroy(); if pet.Companion then pet.Companion:Destroy() end; if pet.Guardian then pet.Guardian:Destroy() end end
   local model=Creature.Create(mutation); model.Parent=visuals
   pet={Model=model,Mutation=mutation,Level=0,Parts={},BaseColors={}}; pets[other]=pet
   for _,part in model:GetDescendants() do
    if part:IsA("BasePart") and (part.Name=="Body" or part.Name=="Ear" or part.Name=="Foot" or part.Name=="body_geom") then pet.BaseColors[part]=part.Color end
   end
  end
  local scale=C.Growth(level)*(mutation=="Mochi" and 1.15 or 1)
  if pet.Level~=level then
   pet.Model:ScaleTo(scale); pet.Level=level
   pet.Parts={}; for _,p in pet.Model:GetDescendants() do if p:IsA("BasePart") then pet.Parts[p]=p.Size end end
  end
  local nature=other:GetAttribute("NatureDNA") or 0; local fire=other:GetAttribute("FireDNA") or 0; local electric=other:GetAttribute("ElectricDNA") or 0
  local strength=other:GetAttribute("DNAStrength") or 0
  if pet.DNANature~=nature or pet.DNAFire~=fire or pet.DNAElectric~=electric or pet.DNAStrength~=strength then
   local tint=Color3.new(nature*.55+fire*.98+electric*.98,nature*.82+fire*.55+electric*.83,nature*.55+fire*.4+electric*.43)
   local amount=strength*(mutation=="Mochi" and .75 or .22)
   for part,baseColor in pet.BaseColors do part.Color=baseColor:Lerp(tint,amount) end
   pet.DNANature=nature; pet.DNAFire=fire; pet.DNAElectric=electric; pet.DNAStrength=strength
  end
  local moving=r.AssemblyLinearVelocity.Magnitude>2
  local reduced=data and data.Settings.ReducedMotion
  local bounce=not reduced and (moving and math.abs(math.sin(now*10))*.28 or math.sin(now*2)*.08) or 0
  local target=r.CFrame*CFrame.new(4+scale*.5,-2.7+1.6*scale+bounce,.35)
  if not moving then
   local look=other==player and workspace.CurrentCamera.CFrame.Position or r.Position
   local flat=Vector3.new(look.X,target.Position.Y,look.Z)
   if (flat-target.Position).Magnitude>.1 then target=CFrame.lookAt(target.Position,flat) end
  end
  pet.Frame=pet.Frame and pet.Frame:Lerp(target,math.min(step*12,1)) or target
  local age=workspace:GetServerTimeNow()-(other:GetAttribute("LastEat") or 0)
  local bite=not reduced and age>=0 and age<.78 and math.sin(math.pi*age/.78) or 0
  local chew=bite*math.sin((age-.34)*22)
  local pose=pet.Frame*CFrame.new(0,.5*bite,-.19*bite)*CFrame.Angles(.29*bite-.15*chew,0,.1*bite)
  pet.Model:PivotTo(pose)
  local showCompanion=other:GetAttribute("PetUnlocked") and not (data and data.Settings.ShowPets==false)
  if showCompanion then
   if not pet.Companion then pet.Companion=Creature.CreatePet(); pet.Companion:ScaleTo(1.12); pet.Companion.Parent=visuals end
   local companionTarget=r.CFrame*CFrame.new(-2.4,-.95+math.sin(now*4+other.UserId)*.12,1.7)
   if not moving then
    local cameraPoint=workspace.CurrentCamera.CFrame.Position
    local flat=Vector3.new(cameraPoint.X,companionTarget.Position.Y,cameraPoint.Z)
    if (flat-companionTarget.Position).Magnitude>.1 then companionTarget=CFrame.lookAt(companionTarget.Position,flat) end
   end
   pet.CompanionFrame=pet.CompanionFrame and pet.CompanionFrame:Lerp(companionTarget,math.min(step*9,1)) or companionTarget
   pet.Companion:PivotTo(pet.CompanionFrame)
  elseif pet.Companion then pet.Companion:Destroy(); pet.Companion=nil; pet.CompanionFrame=nil end
  local showGuardian=other:GetAttribute("GuardianUnlocked") and not (data and data.Settings.ShowGuardians==false)
  if showGuardian then
   if not pet.Guardian then pet.Guardian=Creature.CreateGuardian(); pet.Guardian:ScaleTo(.57); pet.Guardian.Parent=visuals end
   local guardianTarget=r.CFrame*CFrame.new(4.7,1.0+math.sin(now*2+other.UserId)*.12,-2.5)
   if not moving then
    local cameraPoint=workspace.CurrentCamera.CFrame.Position
    local flat=Vector3.new(cameraPoint.X,guardianTarget.Position.Y,cameraPoint.Z)
    if (flat-guardianTarget.Position).Magnitude>.1 then guardianTarget=CFrame.lookAt(guardianTarget.Position,flat) end
   end
   pet.GuardianFrame=pet.GuardianFrame and pet.GuardianFrame:Lerp(guardianTarget,math.min(step*6,1)) or guardianTarget
   pet.Guardian:PivotTo(pet.GuardianFrame)
  elseif pet.Guardian then pet.Guardian:Destroy(); pet.Guardian=nil; pet.GuardianFrame=nil end
  local eatAge=workspace:GetServerTimeNow()-(other:GetAttribute("LastEat") or 0)
  for p,size in pet.Parts do
   if p.Name=="Pupil" or p.Name=="Eye" then p.Size=Vector3.new(size.X,size.Y*((now+other.UserId%5)%4>.0 and (now+other.UserId%5)%4<.12 and .12 or 1),size.Z)
   elseif p.Name=="Mouth" then p.Size=Vector3.new(size.X,size.Y*(eatAge<.5 and 1+math.abs(math.sin(eatAge*20))*2 or 1),size.Z)
   elseif p.Name=="Body" or p.Name=="body_geom" then
    if not reduced then
     p.Size=Vector3.new(size.X*(1+.06*chew),size.Y*(1+.018*math.sin(now*3)-.09*chew),size.Z)
    elseif p.Size~=size then p.Size=size end
   end
  end
 end
 for other,pet in pets do if not other.Parent then pet.Model:Destroy(); if pet.Companion then pet.Companion:Destroy() end; if pet.Guardian then pet.Guardian:Destroy() end; pets[other]=nil end end
 if scan>.2 then
  scan=0; nearest=nil; local best=C.BaseReach+(data and data.Upgrades.Reach*2 or 0)
  local boss=workspace:FindFirstChild("BrambleGolem")
  -- Keep the avatar and attack warning readable when the camera passes through
  -- the large non-colliding boss. This is cosmetic and never changes hit logic.
  if boss and boss.PrimaryPart then
   local camera=workspace.CurrentCamera
   local inside=camera and (camera.CFrame.Position-boss.PrimaryPart.Position).Magnitude<6.5
   for _,piece in boss:GetDescendants() do
    if piece:IsA("BasePart") then piece.LocalTransparencyModifier=inside and .88 or 0 end
   end
  end
  local nearBoss=boss and boss.PrimaryPart and ownRoot and (boss.PrimaryPart.Position-ownRoot.Position).Magnitude<38 and not modal.Visible
  local world=boss and boss:GetAttribute("WorldState")
  local active=world=="Active"
  local announced=world=="Announced" or world=="Preparing"
  join.Visible=(active or announced) and not modal.Visible and not nearBoss
  if join.Visible then
   local remaining=math.max(0,math.ceil((boss:GetAttribute(active and "WorldEnd" or "NextWorld") or 0)-workspace:GetServerTimeNow()))
   join.Interactable=active
   join.BackgroundColor3=Color3.fromHex(active and "882E28" or "233D38")
   join.Text=(active and "JOIN BATTLE" or "BRAMBLE AWAKENS").."  •  "..string.format("%d:%02d",math.floor(remaining/60),remaining%60)
  end
  bossPanel.Visible=nearBoss and not modal.Visible or false
  objective.Visible=not nearBoss and not modal.Visible
  status.Visible=not modal.Visible and not (nearBoss and gui.AbsoluteSize.Y<=480)
  if nearBoss then
   local health=boss:GetAttribute("Health") or 0; local maximum=boss:GetAttribute("MaxHealth") or 1
   bossFill.Size=UDim2.fromScale(health/maximum,1)
  local camera=workspace.CurrentCamera
  local screen,inView=camera:WorldToViewportPoint(boss.PrimaryPart.Position)
  local cue=""
  if not inView then
   cue=screen.Z<=0 and " • BEHIND" or screen.X<0 and " ←" or screen.X>camera.ViewportSize.X and " →" or " • LOOK"
  end
  bossTitle.Text=(active and "WORLD • BRAMBLE" or "BRAMBLE GOLEM").."  •  PHASE "..(boss:GetAttribute("Phase") or 1)..cue
   bossDetail.Text=health.." HP  |  "..(boss:GetAttribute("TimeLeft") or 180).."s  |  Your damage: "..(boss:GetAttribute("Contribution_"..player.UserId) or 0)
   bossWarning.Text=boss:GetAttribute("State")=="Telegraph" and "ROOT SLAM — MOVE!" or boss:GetAttribute("State")=="Expired" and "EVENT ENDED" or health==0 and "VICTORY!" or "Reward: 100 crumbs + 180 XP"
  end
  local folder=workspace:FindFirstChild("Edibles")
  if folder and ownRoot then
   for _,food in folder:GetChildren() do
    if food:GetAttribute("Available") and food.PrimaryPart then
     local distance=(food.PrimaryPart.Position-ownRoot.Position).Magnitude
     if distance<best then best=distance; nearest=food end
    end
   end
  end
  highlight.Adornee=nearest
  local def=nearest and C.ById[nearest:GetAttribute("FoodId")]
  targetLabel.Text=def and (def.Name.."  /  "..def.Family.."  /  Level "..def.Level) or "Follow the snack trail • WASD / stick to move"
  local touch=UIS.PreferredInput==Enum.PreferredInput.Touch
  feedButton.Text=touch and "FEED MOCHI" or data and data.Mutation~="Mochi" and "FEED  [X]" or "FEED  [E / X]"
  local m=data and C.MutationById[data.Mutation]
  local cooldown=math.ceil(abilityRemaining-workspace:GetServerTimeNow())
  abilityButton.Text=m and (cooldown>0 and ("READY IN "..cooldown.."s") or (m.Ability..(touch and "" or " [Q / Y]"))) or "FEED TO EVOLVE"
  refreshCombat()
 end
end)
action:FireServer("Sync")
task.delay(3,function() if not data then action:FireServer("Sync") end end)
print("FEED IT client ready: responsive HUD, InputActions, animated companions and journals.")
