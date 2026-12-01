-- [ts]: GenLv5Sfx.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 5
local thread = ____Dora.thread -- 5
local ____Music = require("Agent.Gen.Music") -- 6
local defineMusic = ____Music.defineMusic -- 6
local generateMusicAsync = ____Music.generateMusicAsync -- 6
--- 单发：一个音，最短
local function one(pitch, vel, dur) -- 11
	if vel == nil then -- 11
		vel = 0.9 -- 11
	end -- 11
	if dur == nil then -- 11
		dur = 0.12 -- 11
	end -- 11
	return {{pitch = pitch, start = 0, duration = dur, velocity = vel}} -- 11
end -- 11
local SHOTS = { -- 13
	{ -- 15
		out = "Audio/sfx_arrow.wav", -- 15
		ins = "pluck", -- 15
		notes = one("A5", 0.55, 0.1), -- 15
		bpm = 120, -- 15
		bars = 1, -- 15
		fx = {lowPass = 0.9} -- 15
	}, -- 15
	{ -- 17
		out = "Audio/sfx5_arrow.wav", -- 17
		ins = "pluck", -- 17
		notes = {{pitch = "G5", start = 0, duration = 0.07, velocity = 0.7}, {pitch = "D5", start = 0.05, duration = 0.14, velocity = 0.45}}, -- 17
		bpm = 120, -- 20
		bars = 1, -- 20
		fx = {lowPass = 0.85} -- 20
	}, -- 20
	{ -- 22
		out = "Audio/sfx_hit.wav", -- 22
		ins = "pluck", -- 22
		notes = one("E4", 0.8, 0.09), -- 22
		bpm = 120, -- 22
		bars = 1, -- 22
		fx = {lowPass = 0.55} -- 22
	}, -- 22
	{ -- 24
		out = "Audio/sfx_kill.wav", -- 24
		ins = "sub", -- 24
		notes = one("C2", 0.95, 0.16), -- 24
		bpm = 120, -- 24
		bars = 1, -- 24
		fx = {lowPass = 0.45} -- 24
	}, -- 24
	{ -- 26
		out = "Audio/sfx_wallhit.wav", -- 26
		ins = "noise", -- 26
		notes = one("C2", 0.7, 0.1), -- 26
		bpm = 120, -- 26
		bars = 1, -- 26
		fx = {lowPass = 0.4, distortion = 0.25} -- 26
	}, -- 26
	{ -- 28
		out = "Audio/sfx_break.wav", -- 28
		ins = "sub", -- 28
		notes = {{pitch = "A2", start = 0, duration = 0.4, velocity = 0.95}, {pitch = "E2", start = 0.35, duration = 0.5, velocity = 0.9}, {pitch = "C2", start = 0.75, duration = 1, velocity = 0.95}}, -- 28
		bpm = 100, -- 32
		bars = 2, -- 32
		fx = {lowPass = 0.5, distortion = 0.3, reverb = 0.3} -- 32
	}, -- 32
	{ -- 34
		out = "Audio/sfx_win.wav", -- 34
		ins = "pluck", -- 34
		notes = {{pitch = "D4", start = 0, duration = 0.3, velocity = 0.75}, {pitch = "F#4", start = 0.25, duration = 0.3, velocity = 0.8}, {pitch = "A4", start = 0.5, duration = 0.9, velocity = 0.85}}, -- 34
		bpm = 100, -- 38
		bars = 2, -- 38
		fx = {reverb = 0.35} -- 38
	} -- 38
} -- 38
function ____exports.generateLv5Sfx(projectDir) -- 41
	thread(function() -- 42
		for ____, s in ipairs(SHOTS) do -- 43
			local def = defineMusic({ -- 44
				output = s.out, -- 45
				synth = {sampleRate = 44100, polyphony = 16}, -- 46
				score = {bpm = s.bpm, beatsPerBar = 4, bars = s.bars, tracks = {{instrument = s.ins, notes = s.notes, volume = 0.9, role = "melody"}}}, -- 47
				effects = s.fx, -- 53
				exports = {midi = false, stems = false} -- 54
			}) -- 54
			local r = generateMusicAsync(projectDir, def, {}) -- 56
			if r.success then -- 56
				print(((("[Sfx] " .. r.path) .. "  ") .. __TS__NumberToFixed(r.durationSeconds, 2)) .. "s") -- 58
			else -- 58
				print("[Sfx] 失败 " .. r.message) -- 60
			end -- 60
		end -- 60
		print("[Sfx] 全部完成") -- 63
	end) -- 42
end -- 41
return ____exports -- 41