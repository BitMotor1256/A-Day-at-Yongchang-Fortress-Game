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
		out = "Audio/sfx_hit.wav", -- 17
		ins = "pluck", -- 17
		notes = one("E4", 0.8, 0.09), -- 17
		bpm = 120, -- 17
		bars = 1, -- 17
		fx = {lowPass = 0.55} -- 17
	}, -- 17
	{ -- 19
		out = "Audio/sfx_kill.wav", -- 19
		ins = "sub", -- 19
		notes = one("C2", 0.95, 0.16), -- 19
		bpm = 120, -- 19
		bars = 1, -- 19
		fx = {lowPass = 0.45} -- 19
	}, -- 19
	{ -- 21
		out = "Audio/sfx_wallhit.wav", -- 21
		ins = "noise", -- 21
		notes = one("C2", 0.7, 0.1), -- 21
		bpm = 120, -- 21
		bars = 1, -- 21
		fx = {lowPass = 0.4, distortion = 0.25} -- 21
	}, -- 21
	{ -- 23
		out = "Audio/sfx_break.wav", -- 23
		ins = "sub", -- 23
		notes = {{pitch = "A2", start = 0, duration = 0.4, velocity = 0.95}, {pitch = "E2", start = 0.35, duration = 0.5, velocity = 0.9}, {pitch = "C2", start = 0.75, duration = 1, velocity = 0.95}}, -- 23
		bpm = 100, -- 27
		bars = 2, -- 27
		fx = {lowPass = 0.5, distortion = 0.3, reverb = 0.3} -- 27
	}, -- 27
	{ -- 29
		out = "Audio/sfx_win.wav", -- 29
		ins = "pluck", -- 29
		notes = {{pitch = "D4", start = 0, duration = 0.3, velocity = 0.75}, {pitch = "F#4", start = 0.25, duration = 0.3, velocity = 0.8}, {pitch = "A4", start = 0.5, duration = 0.9, velocity = 0.85}}, -- 29
		bpm = 100, -- 33
		bars = 2, -- 33
		fx = {reverb = 0.35} -- 33
	} -- 33
} -- 33
function ____exports.generateLv5Sfx(projectDir) -- 36
	thread(function() -- 37
		for ____, s in ipairs(SHOTS) do -- 38
			local def = defineMusic({ -- 39
				output = s.out, -- 40
				synth = {sampleRate = 44100, polyphony = 16}, -- 41
				score = {bpm = s.bpm, beatsPerBar = 4, bars = s.bars, tracks = {{instrument = s.ins, notes = s.notes, volume = 0.9, role = "melody"}}}, -- 42
				effects = s.fx, -- 48
				exports = {midi = false, stems = false} -- 49
			}) -- 49
			local r = generateMusicAsync(projectDir, def, {}) -- 51
			if r.success then -- 51
				print(((("[Sfx] " .. r.path) .. "  ") .. __TS__NumberToFixed(r.durationSeconds, 2)) .. "s") -- 53
			else -- 53
				print("[Sfx] 失败 " .. r.message) -- 55
			end -- 55
		end -- 55
		print("[Sfx] 全部完成") -- 58
	end) -- 37
end -- 36
return ____exports -- 36