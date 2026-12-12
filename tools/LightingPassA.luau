-- FEED IT art direction, lighting pass A. Run in Studio Edit, then save.
-- Restrained warm late-afternoon sun and cool ambient fill; no asset uploads.
local lighting=game:GetService("Lighting")
lighting.LightingStyle=Enum.LightingStyle.Realistic
lighting.GlobalShadows=true
lighting.PrioritizeLightingQuality=true
lighting.Brightness=1.6
lighting.ExposureCompensation=-.22
lighting.ClockTime=16.2
lighting.GeographicLatitude=35
lighting.ShadowSoftness=.42
lighting.Ambient=Color3.fromRGB(73,83,103)
lighting.OutdoorAmbient=Color3.fromRGB(111,132,151)
lighting.ColorShift_Top=Color3.fromRGB(255,220,181)
lighting.ColorShift_Bottom=Color3.fromRGB(109,120,143)
lighting.EnvironmentDiffuseScale=.55
lighting.EnvironmentSpecularScale=.15

local atmosphere=lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
atmosphere.Name="SnackVillageAtmosphere"; atmosphere.Parent=lighting
atmosphere.Density=.23; atmosphere.Offset=.08; atmosphere.Haze=.28; atmosphere.Glare=.08
atmosphere.Color=Color3.fromRGB(223,232,239)
atmosphere.Decay=Color3.fromRGB(238,192,161)

local color=lighting:FindFirstChildOfClass("ColorCorrectionEffect") or Instance.new("ColorCorrectionEffect")
color.Name="SnackVillageColor"; color.Parent=lighting; color.Enabled=true
color.Brightness=-.015; color.Contrast=.12; color.Saturation=.02
color.TintColor=Color3.fromRGB(255,247,232)

local bloom=lighting:FindFirstChildOfClass("BloomEffect") or Instance.new("BloomEffect")
bloom.Name="SnackVillageBloom"; bloom.Parent=lighting; bloom.Enabled=true
bloom.Intensity=.06; bloom.Size=20; bloom.Threshold=1.2

local rays=lighting:FindFirstChildOfClass("SunRaysEffect") or Instance.new("SunRaysEffect")
rays.Name="SnackVillageSunRays"; rays.Parent=lighting; rays.Enabled=true
rays.Intensity=.025; rays.Spread=.78

for _,effect in lighting:GetChildren() do
 if effect:IsA("ColorGradingEffect") then effect.Enabled=false end
end
local sky=lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky")
sky.Name="SnackVillageSky"; sky.Parent=lighting
local terrain=workspace.Terrain
local clouds=terrain:FindFirstChildOfClass("Clouds") or Instance.new("Clouds")
clouds.Name="SnackVillageClouds"; clouds.Parent=terrain
clouds.Cover=.22; clouds.Density=.35; clouds.Color=Color3.fromRGB(247,240,222)
return {style=tostring(lighting.LightingStyle),shadows=lighting.GlobalShadows,sky=sky.Name,clouds=clouds.Name}
