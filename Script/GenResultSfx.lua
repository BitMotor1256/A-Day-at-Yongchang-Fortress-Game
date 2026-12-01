-- [ts]: GenResultSfx.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 2
local thread = ____Dora.thread -- 2
local ____Music = require("Agent.Gen.Music") -- 3
local defineMusic = ____Music.defineMusic -- 3
local generateMusicAsync = ____Music.generateMusicAsync -- 3
local KIT = {{ -- 7
	out = "Audio/sfx_win.wav", -- 10
	ins = "pluck", -- 10
	bpm = 100, -- 10
	bars = 2, -- 10
	notes = {{pitch = "D4", start = 0, duration = 0.3, velocity = 0.75}, {pitch = "F#4", start = 0.25, duration = 0.3, velocity = 0.8}, {pitch = "A4", start = 0.5, duration = 0.9, velocity = 0.85}}, -- 11
	fx = {reverb = 0.32} -- 16
}, { -- 16
	out = "Audio/sfx_lose.wav", -- 20
	ins = "sub", -- 20
	bpm = 96, -- 20
	bars = 2, -- 20
	notes = {{pitch = "A2", start = 0, duration = 0.4, velocity = 0.9}, {pitch = "E2", start = 0.35, duration = 0.5, velocity = 0.85}, {pitch = "C2", start = 0.75, duration = 0.9, velocity = 0.9}}, -- 21
	fx = {lowPass = 0.5, reverb = 0.22} -- 26
}} -- 26
function ____exports.generateResultSfx(projectDir) -- 30
	thread(function() -- 31
		for ____, s in ipairs(KIT) do -- 32
			local def = defineMusic({ -- 33
				output = s.out, -- 34
				synth = {sampleRate = 44100, polyphony = 16}, -- 35
				score = {bpm = s.bpm, beatsPerBar = 4, bars = s.bars, tracks = {{instrument = s.ins, notes = s.notes, volume = 0.9, role = "melody"}}}, -- 36
				effects = s.fx, -- 37
				exports = {midi = false, stems = false} -- 38
			}) -- 38
			local r = generateMusicAsync(projectDir, def, {}) -- 40
			print("[Sfx] " .. (r.success and ((r.path .. "  ") .. __TS__NumberToFixed(r.durationSeconds, 2)) .. "s" or "失败 " .. r.message)) -- 41
		end -- 41
	end) -- 31
end -- 30
return ____exports -- 30