--!strict

local DataStoreService = game:GetService("DataStoreService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local VERSION = 1
local LOCK_SECONDS = 180
local sessionToken = (`{game.JobId}:{HttpService:GenerateGUID(false)}`)
local store = DataStoreService:GetDataStore(RunService:IsStudio() and "FEEDIT_DEV_V1" or "FEEDIT_PROD_V1")

export type PlayerRecord = {
	SchemaVersion: number,
	XP: number,
	Foods: {[string]: boolean},
	FamilyPoints: {[string]: number},
	Mutations: {[string]: boolean},
	ActiveMutation: string,
	Settings: {ReducedEffects: boolean, ReducedMotion: boolean, Volume: number},
}

type CachedProfile = {record: PlayerRecord, ownsLock: boolean, loaded: boolean}
local profiles: {[number]: CachedProfile} = {}

local function defaultRecord(): PlayerRecord
	return {
		SchemaVersion = VERSION,
		XP = 0,
		Foods = {},
		FamilyPoints = {Fire = 0, Nature = 0, Electric = 0},
		Mutations = {},
		ActiveMutation = "Tiny Blob",
		Settings = {ReducedEffects = false, ReducedMotion = false, Volume = 0.7},
	}
end

local function migrate(raw: any): PlayerRecord
	local record = defaultRecord()
	if typeof(raw) ~= "table" then
		return record
	end
	local data = raw.Data
	if typeof(data) ~= "table" then
		data = raw
	end
	if typeof(data.XP) == "number" and data.XP >= 0 and data.XP < 1e9 then
		record.XP = math.floor(data.XP)
	end
	if typeof(data.Foods) == "table" then
		for key, value in pairs(data.Foods) do
			if typeof(key) == "string" and #key <= 40 and value == true then
				record.Foods[key] = true
			end
		end
	end
	if typeof(data.FamilyPoints) == "table" then
		for _, family in ipairs({"Fire", "Nature", "Electric"}) do
			local value = data.FamilyPoints[family]
			if typeof(value) == "number" and value >= 0 and value < 1e6 then
				record.FamilyPoints[family] = math.floor(value)
			end
		end
	end
	if typeof(data.Mutations) == "table" then
		for key, value in pairs(data.Mutations) do
			if typeof(key) == "string" and #key <= 40 and value == true then
				record.Mutations[key] = true
			end
		end
	end
	if typeof(data.ActiveMutation) == "string" and #data.ActiveMutation <= 40 then
		record.ActiveMutation = data.ActiveMutation
	end
	if typeof(data.Settings) == "table" then
		local settings = data.Settings
		record.Settings.ReducedEffects = settings.ReducedEffects == true
		record.Settings.ReducedMotion = settings.ReducedMotion == true
		if typeof(settings.Volume) == "number" and settings.Volume >= 0 and settings.Volume <= 1 then
			record.Settings.Volume = settings.Volume
		end
	end
	return record
end

local DataService = {}

function DataService.Load(player: Player): (PlayerRecord, boolean)
	local key = `u_{player.UserId}`
	local attempts = 0
	local result: any = nil
	local success = false
	local ownsLock = false
	while attempts < 4 and not success do
		attempts += 1
		local ok, value = pcall(function()
			return store:UpdateAsync(key, function(old: any)
				local now = os.time()
				if typeof(old) == "table" and typeof(old.Lock) == "table" then
					local lock = old.Lock
					if typeof(lock.ExpiresAt) == "number" and lock.ExpiresAt > now and lock.Token ~= sessionToken then
						return nil
					end
				end
				local nextRecord = migrate(old)
				ownsLock = true
				return {SchemaVersion = VERSION, Data = nextRecord, Lock = {Token = sessionToken, ExpiresAt = now + LOCK_SECONDS}}
			end)
		end)
		success = ok
		result = value
		if not ok then
			task.wait(math.min(2 ^ (attempts - 1), 8))
		end
	end
	if success and ownsLock and typeof(result) == "table" then
		local record = migrate(result)
		profiles[player.UserId] = {record = record, ownsLock = true, loaded = true}
		return record, true
	end
	-- Fail closed: this temporary session record is never written, so a read outage
	-- cannot replace an existing profile with defaults.
	local record = defaultRecord()
	profiles[player.UserId] = {record = record, ownsLock = false, loaded = false}
	return record, false
end

function DataService.Save(player: Player): boolean
	local profile = profiles[player.UserId]
	if not profile or not profile.loaded or not profile.ownsLock then
		return false
	end
	local key = `u_{player.UserId}`
	for attempt = 1, 4 do
		local ok, updated = pcall(function()
			return store:UpdateAsync(key, function(old: any)
				if typeof(old) ~= "table" or typeof(old.Lock) ~= "table" or old.Lock.Token ~= sessionToken then
					return nil
				end
			return {SchemaVersion = VERSION, Data = profile.record, Lock = {Token = sessionToken, ExpiresAt = os.time() + LOCK_SECONDS}}
			end)
		end)
		if ok and updated ~= nil then
			return true
		end
		if not ok then
			task.wait(math.min(2 ^ (attempt - 1), 8))
		end
	end
	return false
end

function DataService.Release(player: Player)
	local profile = profiles[player.UserId]
	if profile and profile.loaded and profile.ownsLock then
		pcall(function()
			store:UpdateAsync(`u_{player.UserId}`, function(old: any)
				if typeof(old) == "table" and typeof(old.Lock) == "table" and old.Lock.Token == sessionToken then
					old.Lock = nil
					return old
				end
				return nil
			end)
		end)
	end
	profiles[player.UserId] = nil
end

return DataService
