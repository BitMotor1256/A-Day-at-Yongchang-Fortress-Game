-- [ts]: GenExtraSfx.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 2
local thread = ____Dora.thread -- 2
local ____Music = require("Agent.Gen.Music") -- 3
local defineMusic = ____Music.defineMusic -- 3
local generateMusicAsync = ____Music.generateMusicAsync -- 3
local KIT = { -- 8
	{out = "Audio/sfx3_up1.wav", ins = "bell", notes = {{pitch = "A5", start = 0, duration = 0.2, velocity = 0.6}}, fx = {reverb = 0.2}}, -- 10
	{out = "Audio/sfx3_up2.wav", ins = "bell", notes = {{pitch = "E5", start = 0, duration = 0.3, velocity = 0.7}}, fx = {reverb = 0.25}}, -- 11
	{ -- 12
		out = "Audio/sfx3_up3.wav", -- 12
		ins = "bell", -- 12
		notes = {{pitch = "A4", start = 0, duration = 0.4, velocity = 0.75}, {pitch = "D4", start = 0.25, duration = 0.6, velocity = 0.7}}, -- 12
		bpm = 100, -- 15
		bars = 2, -- 15
		fx = {reverb = 0.3} -- 15
	}, -- 15
	{out = "Audio/sfx4_land.wav", ins = "noise", notes = {{pitch = "C2", start = 0, duration = 0.08, velocity = 0.5}}, fx = {lowPass = 0.3}}, -- 17
	{out = "Audio/sfx4_pickup.wav", ins = "pluck", notes = {{pitch = "E5", start = 0, duration = 0.12, velocity = 0.55}}, fx = {lowPass = 0.8}}, -- 18
	{out = "Audio/sfx5_pickup.wav", ins = "bell", notes = {{pitch = "D5", start = 0, duration = 0.18, velocity = 0.6}}, fx = {reverb = 0.2}} -- 20
} -- 20
function ____exports.generateExtraSfx(projectDir) -- 23
	thread(function() -- 24
		for ____, s in ipairs(KIT) do -- 25
			local def = defineMusic({ -- 26
				output = s.out, -- 27
				synth = {sampleRate = 44100, polyphony = 16}, -- 28
				score = {bpm = s.bpm ~= nil and s.bpm or 120, beatsPerBar = 4, bars = s.bars ~= nil and s.bars or 1, tracks = {{instrument = s.ins, notes = s.notes, volume = 0.9, role = "melody"}}}, -- 29
				effects = s.fx, -- 30
				exports = {midi = false, stems = false} -- 31
			}) -- 31
			local r = generateMusicAsync(projectDir, def, {}) -- 33
			print("[Sfx] " .. (r.success and r.path or "失败 " .. r.message)) -- 34
		end -- 34
	end) -- 24
end -- 23
return ____exports -- 23