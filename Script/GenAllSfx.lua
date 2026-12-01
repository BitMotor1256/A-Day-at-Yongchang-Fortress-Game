-- [ts]: GenAllSfx.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local thread = ____Dora.thread -- 9
local ____Music = require("Agent.Gen.Music") -- 10
local defineMusic = ____Music.defineMusic -- 10
local generateMusicAsync = ____Music.generateMusicAsync -- 10
local KIT = { -- 15
	{out = "Audio/sfx1_place.wav", ins = "pluck", notes = {{pitch = "D3", start = 0, duration = 0.12, velocity = 0.8}}, fx = {lowPass = 0.6}}, -- 17
	{out = "Audio/sfx1_turn.wav", ins = "triangle", notes = {{pitch = "A4", start = 0, duration = 0.07, velocity = 0.45}}}, -- 18
	{out = "Audio/sfx1_fit.wav", ins = "sub", notes = {{pitch = "G2", start = 0, duration = 0.18, velocity = 0.9}}, fx = {lowPass = 0.5}}, -- 19
	{out = "Audio/sfx1_miss.wav", ins = "noise", notes = {{pitch = "C3", start = 0, duration = 0.06, velocity = 0.35}}, fx = {lowPass = 0.35}}, -- 20
	{ -- 21
		out = "Audio/sfx1_clear.wav", -- 21
		ins = "pluck", -- 21
		notes = {{pitch = "D4", start = 0, duration = 0.25, velocity = 0.7}, {pitch = "A4", start = 0.2, duration = 0.6, velocity = 0.8}}, -- 21
		bpm = 100, -- 24
		bars = 2, -- 24
		fx = {reverb = 0.3} -- 24
	}, -- 24
	{out = "Audio/sfx2_tap.wav", ins = "pluck", notes = {{pitch = "F4", start = 0, duration = 0.08, velocity = 0.7}}}, -- 27
	{out = "Audio/sfx2_hit.wav", ins = "fm", notes = {{pitch = "D4", start = 0, duration = 0.12, velocity = 0.85}}, fx = {lowPass = 0.7}}, -- 28
	{out = "Audio/sfx2_miss.wav", ins = "sine", notes = {{pitch = "F3", start = 0, duration = 0.1, velocity = 0.3}}}, -- 29
	{ -- 30
		out = "Audio/sfx2_combo.wav", -- 30
		ins = "bell", -- 30
		notes = {{pitch = "A4", start = 0, duration = 0.1, velocity = 0.6}, {pitch = "D5", start = 0.1, duration = 0.3, velocity = 0.7}}, -- 30
		bpm = 120, -- 33
		bars = 1, -- 33
		fx = {reverb = 0.25} -- 33
	}, -- 33
	{out = "Audio/sfx3_dig.wav", ins = "noise", notes = {{pitch = "G2", start = 0, duration = 0.14, velocity = 0.6}}, fx = {lowPass = 0.3}}, -- 36
	{out = "Audio/sfx3_water.wav", ins = "noise", notes = {{pitch = "C4", start = 0, duration = 0.6, velocity = 0.35}}, fx = {lowPass = 0.75, reverb = 0.4}}, -- 37
	{out = "Audio/sfx3_gate.wav", ins = "sub", notes = {{pitch = "F2", start = 0, duration = 0.3, velocity = 0.85}}, fx = {lowPass = 0.45}}, -- 38
	{ -- 39
		out = "Audio/sfx3_dry.wav", -- 39
		ins = "sine", -- 39
		notes = {{pitch = "D3", start = 0, duration = 0.3, velocity = 0.5}, {pitch = "A2", start = 0.25, duration = 0.6, velocity = 0.45}}, -- 39
		bpm = 90, -- 42
		bars = 2 -- 42
	}, -- 42
	{out = "Audio/sfx4_wood.wav", ins = "pluck", notes = {{pitch = "C3", start = 0, duration = 0.1, velocity = 0.8}}, fx = {lowPass = 0.45}}, -- 45
	{out = "Audio/sfx4_cannon.wav", ins = "noise", notes = {{pitch = "C2", start = 0, duration = 0.28, velocity = 0.95}}, fx = {lowPass = 0.35, distortion = 0.4, reverb = 0.2}}, -- 46
	{out = "Audio/sfx4_approach.wav", ins = "sub", notes = {{pitch = "A1", start = 0, duration = 0.5, velocity = 0.6}}, fx = {lowPass = 0.4}}, -- 47
	{out = "Audio/sfx4_report.wav", ins = "bell", notes = {{pitch = "E5", start = 0, duration = 0.5, velocity = 0.55}}, fx = {reverb = 0.45}} -- 48
} -- 48
function ____exports.generateAllSfx(projectDir) -- 51
	thread(function() -- 52
		for ____, s in ipairs(KIT) do -- 53
			local def = defineMusic({ -- 54
				output = s.out, -- 55
				synth = {sampleRate = 44100, polyphony = 16}, -- 56
				score = {bpm = s.bpm ~= nil and s.bpm or 120, beatsPerBar = 4, bars = s.bars ~= nil and s.bars or 1, tracks = {{instrument = s.ins, notes = s.notes, volume = 0.9, role = "melody"}}}, -- 57
				effects = s.fx, -- 58
				exports = {midi = false, stems = false} -- 59
			}) -- 59
			local r = generateMusicAsync(projectDir, def, {}) -- 61
			print("[Sfx] " .. (r.success and ((r.path .. "  ") .. __TS__NumberToFixed(r.durationSeconds, 2)) .. "s" or "失败 " .. r.message)) -- 62
		end -- 62
		print("[Sfx] 全关卡完成") -- 64
	end) -- 52
end -- 51
return ____exports -- 51