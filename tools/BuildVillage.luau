local RS=game:GetService("ReplicatedStorage")
local SS=game:GetService("ServerStorage")
local folder=workspace:FindFirstChild("FeedItWorld")
if not folder then folder=Instance.new("Folder"); folder.Name="FeedItWorld"; folder.Parent=workspace end
local village=folder:FindFirstChild("SnackVillage")
if village then village:Destroy() end
village=Instance.new("ProceduralModel"); village.Name="SnackVillage"; village.WorldPivot=CFrame.new(); village.Parent=folder
village.Size=Vector3.new(640,80,360)
village.Generator=SS.VillageGenerator
village:WaitForGenerationAsync()
local spawn=folder:FindFirstChild("Arrival") or Instance.new("SpawnLocation")
spawn.Name="Arrival"; spawn.Size=Vector3.new(8,1,8); spawn.Position=Vector3.new(0,1.8,57); spawn.Transparency=1; spawn.CanCollide=false; spawn.Anchored=true; spawn.Neutral=true; spawn.Duration=0; spawn.Parent=folder
local old=folder:FindFirstChild("VillageMascot"); if old then old:Destroy() end
-- Clone the saved model directly. Edit-mode ModuleScript require caches old
-- constructors after Source replacement, which left the monument primitive.
local mascot=RS.CreatureAssets.MochiBase:Clone(); mascot.Name="VillageMascot"; mascot:ScaleTo(1.25); mascot:PivotTo(CFrame.new(0,6.5,43)*CFrame.Angles(0,math.pi,0)); mascot.Parent=folder
-- Lighting is authored separately by tools/LightingPassA.luau; rebuilding
-- the village must not restore the rejected flat-lighting configuration.
game:GetService("StarterPlayer").CameraMaxZoomDistance=65
game:GetService("StarterPlayer").CameraMinZoomDistance=8
workspace.CurrentCamera.CFrame=CFrame.lookAt(Vector3.new(125,115,170),Vector3.new(0,2,-12))
return {generationError=village.GenerationError,descendants=#folder:GetDescendants()}
