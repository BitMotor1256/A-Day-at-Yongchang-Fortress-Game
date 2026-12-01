-- [ts]: BrickGame.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArraySort = ____lualib.__TS__ArraySort -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ArraySplice = ____lualib.__TS__ArraySplice -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 8
local Color = ____Dora.Color -- 9
local Label = ____Dora.Label -- 10
local Node = ____Dora.Node -- 11
local Size = ____Dora.Size -- 12
local Sprite = ____Dora.Sprite -- 13
local Vec2 = ____Dora.Vec2 -- 15
local View = ____Dora.View -- 16
local ____Bgm = require("Script.Bgm") -- 18
local playLevelTrack = ____Bgm.playLevelTrack -- 18
local stopLevelTrack = ____Bgm.stopLevelTrack -- 18
local ____Dora = require("Dora") -- 19
local Audio = ____Dora.Audio -- 19
local ____Pause = require("Script.Pause") -- 20
local isPaused = ____Pause.isPaused -- 20
local W = 1280 -- 22
local H = 800 -- 23
local PAD_Y = 2 -- 24
local CELL = 56 -- 26
local ROWS = 6 -- 27
local GAPS_TO_WIN = 10 -- 28
local SKY_T = 72 -- 30
local SKY_B = 304 -- 30
local TOOTH_H = 36 -- 31
local CAP_H = 14 -- 31
local PAR_T = SKY_B -- 32
local WALL_T = PAR_T + TOOTH_H + CAP_H -- 33
local WALL_B = WALL_T + ROWS * CELL -- 34
local FOOT_B = WALL_B + 12 -- 35
local SLOT_W = 144 -- 37
local SLOT_H = 84 -- 37
local SLOT_GAP = 12 -- 37
local SLOT_Y = 709 -- 37
local HAND_N = 5 -- 38
local CW = 30 -- 39
local HAND_TOTAL = HAND_N * SLOT_W + (HAND_N - 1) * SLOT_GAP -- 40
local HAND_X = (W - HAND_TOTAL) / 2 -- 41
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 43
local FONT_M = "Font/SourceHanSerifSC-Medium.ttf" -- 44
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 45
local C_PAPER = Color(237, 227, 200, 255) -- 47
local C_SEAM = Color(168, 159, 127, 255) -- 48
local C_INK = Color(36, 73, 70, 255) -- 49
local C_DEEP = Color(23, 51, 48, 255) -- 50
local C_VERM = Color(163, 59, 42, 255) -- 51
local C_SAND = Color(227, 218, 186, 255) -- 52
local C_TRAY = Color(186, 176, 144, 255) -- 53
local C_TEAL = Color(90, 121, 104, 255) -- 54
local V0 = 200 -- 57
local V_CAP = 320 -- 57
local ROT_LOCK = 0.1 -- 58
local SPAWN_DELAY = 0.8 -- 59
local MAX_GAPS = 2 -- 60
local EASY_GAPS = 4 -- 61
local SHAPES = { -- 64
	I = {{1, 1, 1, 1}}, -- 65
	O = {{1, 1}, {1, 1}}, -- 66
	T = {{1, 1, 1}, {0, 1, 0}}, -- 67
	S = {{0, 1, 1}, {1, 1, 0}}, -- 68
	Z = {{1, 1, 0}, {0, 1, 1}}, -- 69
	J = {{1, 0, 0}, {1, 1, 1}}, -- 70
	L = {{0, 0, 1}, {1, 1, 1}} -- 71
} -- 71
local KEYS = { -- 73
	"I", -- 73
	"O", -- 73
	"T", -- 73
	"S", -- 73
	"Z", -- 73
	"J", -- 73
	"L" -- 73
} -- 73
local function rotCW(m) -- 75
	local h = #m -- 76
	local w = #m[1] -- 76
	local o = {} -- 77
	do -- 77
		local c = 0 -- 78
		while c < w do -- 78
			local row = {} -- 79
			do -- 79
				local r = h - 1 -- 80
				while r >= 0 do -- 80
					row[#row + 1] = m[r + 1][c + 1] -- 80
					r = r - 1 -- 80
				end -- 80
			end -- 80
			o[#o + 1] = row -- 81
			c = c + 1 -- 78
		end -- 78
	end -- 78
	return o -- 83
end -- 75
local function matKey(m) -- 85
	local s = "" -- 86
	do -- 86
		local r = 0 -- 87
		while r < #m do -- 87
			s = s .. table.concat(m[r + 1], "") .. "/" -- 87
			r = r + 1 -- 87
		end -- 87
	end -- 87
	return s -- 88
end -- 85
local function normCells(m) -- 90
	local out = {} -- 91
	do -- 91
		local r = 0 -- 92
		while r < #m do -- 92
			do -- 92
				local c = 0 -- 93
				while c < #m[r + 1] do -- 93
					if m[r + 1][c + 1] ~= 0 then -- 93
						out[#out + 1] = {c, r} -- 94
					end -- 94
					c = c + 1 -- 93
				end -- 93
			end -- 93
			r = r + 1 -- 92
		end -- 92
	end -- 92
	local mc = 99 -- 97
	local mr = 99 -- 97
	for ____, a in ipairs(out) do -- 98
		if a[1] < mc then -- 98
			mc = a[1] -- 98
		end -- 98
		if a[2] < mr then -- 98
			mr = a[2] -- 98
		end -- 98
	end -- 98
	local res = {} -- 99
	for ____, a in ipairs(out) do -- 100
		res[#res + 1] = {a[1] - mc, a[2] - mr} -- 100
	end -- 100
	return res -- 101
end -- 90
local function ckOf(cells) -- 103
	local parts = {} -- 104
	for ____, a in ipairs(cells) do -- 105
		parts[#parts + 1] = (tostring(a[1]) .. ",") .. tostring(a[2]) -- 105
	end -- 105
	__TS__ArraySort(parts) -- 106
	return table.concat(parts, ";") -- 107
end -- 103
local VARIANTS = {} -- 111
do -- 111
	local ki = 0 -- 113
	while ki < #KEYS do -- 113
		local key = KEYS[ki + 1] -- 114
		local list = {} -- 115
		local seen = {} -- 116
		local cur = SHAPES[key] -- 117
		do -- 117
			local i = 0 -- 118
			while i < 4 do -- 118
				local mk = matKey(cur) -- 119
				if not seen[mk] then -- 119
					seen[mk] = true -- 121
					local cells = normCells(cur) -- 122
					local w = 0 -- 123
					local h = 0 -- 123
					for ____, a in ipairs(cells) do -- 124
						if a[1] + 1 > w then -- 124
							w = a[1] + 1 -- 124
						end -- 124
						if a[2] + 1 > h then -- 124
							h = a[2] + 1 -- 124
						end -- 124
					end -- 124
					list[#list + 1] = { -- 125
						cells = cells, -- 125
						ck = ckOf(cells), -- 125
						w = w, -- 125
						h = h -- 125
					} -- 125
				end -- 125
				cur = rotCW(cur) -- 127
				i = i + 1 -- 118
			end -- 118
		end -- 118
		VARIANTS[key] = list -- 129
		ki = ki + 1 -- 113
	end -- 113
end -- 113
function ____exports.createBrickGame(root, onClear, onExit, startPhase) -- 139
	local state, showSet, audio, btnOff -- 139
	playLevelTrack("Audio/lv1_music.ogg") -- 145
	local layer = Node() -- 147
	layer.anchor = Vec2(0, 0) -- 148
	layer.size = Size(W, H) -- 149
	layer.position = Vec2(0, PAD_Y) -- 150
	layer:addTo(root) -- 151
	local function block(parent, x, y, w, h, c) -- 154
		local s = Sprite("Image/StartUI/white.png") -- 157
		s.anchor = Vec2(0, 1) -- 158
		s.size = Size( -- 159
			math.abs(w), -- 159
			math.abs(h) -- 159
		) -- 159
		s.color = c -- 160
		s.position = Vec2(x, H - y) -- 161
		s.visible = false -- 162
		s:addTo(parent) -- 163
		return s -- 164
	end -- 154
	local function show(s, x, y, w, h) -- 166
		s.visible = true -- 167
		s.size = Size(w, h) -- 168
		s.anchor = Vec2(0, 1) -- 172
		s.position = Vec2(x, H - y) -- 173
	end -- 166
	local function hide(s) -- 175
		s.visible = false -- 175
	end -- 175
	local VIEW_S = math.min(View.size.width / W, View.size.height / (H + PAD_Y * 2)) -- 189
	local SS = 2 -- 192
	local function label(parent, font, size, color, x, y, ax, ls) -- 194
		local lb = Label(((font .. ";") .. tostring(math.floor(size * SS + 0.5))) .. ";true") -- 198
		lb.color = color -- 199
		lb.anchor = Vec2(ax, 1) -- 200
		lb.scaleX = 1 / SS -- 201
		lb.scaleY = 1 / SS -- 202
		lb.position = Vec2(x, H - y + size) -- 203
		if ls > 0 then -- 203
			lb.spacing = math.floor(ls * SS + 0.5) -- 204
		end -- 204
		lb:addTo(parent) -- 205
		return lb -- 206
	end -- 194
	block( -- 211
		layer, -- 211
		0, -- 211
		0, -- 211
		W, -- 211
		H, -- 211
		C_PAPER -- 211
	).visible = true -- 211
	local grain = Sprite("Image/StartUI/paper_grain.png") -- 213
	grain.anchor = Vec2(0, 1) -- 214
	grain.size = Size(W, H) -- 215
	grain.position = Vec2(0, H) -- 216
	grain:addTo(layer) -- 217
	local hills = Sprite("Image/StartUI/hills.png") -- 219
	hills.anchor = Vec2(0, 1) -- 220
	hills.size = Size(W, SKY_B - SKY_T) -- 221
	hills.position = Vec2(0, H - SKY_T) -- 222
	hills:addTo(layer) -- 223
	local WZ_X = 28 -- 226
	local WZ_W = 266 -- 226
	local WZ_H = 357 -- 226
	local WZ_BOT = 438 -- 226
	local FACE_LIST = { -- 227
		"smile", -- 227
		"laugh", -- 227
		"dot", -- 227
		"wave", -- 227
		"curvy", -- 227
		"shy", -- 227
		"shyact", -- 227
		"dizzy" -- 227
	} -- 227
	local faces = {} -- 228
	do -- 228
		local i = 0 -- 229
		while i < #FACE_LIST do -- 229
			local s = Sprite(("Image/StartUI/face_" .. FACE_LIST[i + 1]) .. ".png") -- 230
			s.anchor = Vec2(0, 1) -- 231
			s.size = Size(WZ_W, WZ_H) -- 232
			s.position = Vec2(WZ_X, H - (WZ_BOT - WZ_H)) -- 233
			s.opacity = i == 0 and 1 or 0 -- 234
			s:addTo(layer) -- 235
			faces[#faces + 1] = s -- 236
			i = i + 1 -- 229
		end -- 229
	end -- 229
	local faceCur = 0 -- 238
	local dlgBox = Sprite("Image/StartUI/dialog_box.png") -- 240
	dlgBox.anchor = Vec2(0, 1) -- 241
	dlgBox.size = Size(462, 166) -- 242
	dlgBox.position = Vec2(340, H - 122) -- 243
	dlgBox:addTo(layer) -- 244
	local dlgBar = block( -- 246
		layer, -- 246
		368, -- 246
		152, -- 246
		4, -- 246
		15, -- 246
		C_TEAL -- 246
	) -- 246
	dlgBar.visible = true -- 247
	local dlgName = label( -- 248
		layer, -- 248
		FONT_B, -- 248
		16, -- 248
		C_TEAL, -- 248
		382, -- 248
		165, -- 248
		0, -- 248
		3 -- 248
	) -- 248
	dlgName.text = "王梓" -- 249
	local dlgCorner = {} -- 252
	do -- 252
		local i = 0 -- 253
		while i < 8 do -- 253
			local c = block( -- 254
				layer, -- 254
				0, -- 254
				0, -- 254
				1, -- 254
				1, -- 254
				C_VERM -- 254
			) -- 254
			c.visible = true -- 255
			c.opacity = 0.55 -- 256
			dlgCorner[#dlgCorner + 1] = c -- 257
			i = i + 1 -- 253
		end -- 253
	end -- 253
	local function dlgCorners() -- 259
		local x = 354 -- 260
		local y = 136 -- 260
		local w = 434 -- 260
		local h = 138 -- 260
		local len = 13 -- 260
		local t = 1.8 -- 260
		show( -- 261
			dlgCorner[1], -- 261
			x, -- 261
			y, -- 261
			len, -- 261
			t -- 261
		) -- 261
		show( -- 262
			dlgCorner[2], -- 262
			x, -- 262
			y, -- 262
			t, -- 262
			len -- 262
		) -- 262
		show( -- 263
			dlgCorner[3], -- 263
			x + w - len, -- 263
			y, -- 263
			len, -- 263
			t -- 263
		) -- 263
		show( -- 264
			dlgCorner[4], -- 264
			x + w - t, -- 264
			y, -- 264
			t, -- 264
			len -- 264
		) -- 264
		show( -- 265
			dlgCorner[5], -- 265
			x, -- 265
			y + h - t, -- 265
			len, -- 265
			t -- 265
		) -- 265
		show( -- 266
			dlgCorner[6], -- 266
			x, -- 266
			y + h - len, -- 266
			t, -- 266
			len -- 266
		) -- 266
		show( -- 267
			dlgCorner[7], -- 267
			x + w - len, -- 267
			y + h - t, -- 267
			len, -- 267
			t -- 267
		) -- 267
		show( -- 268
			dlgCorner[8], -- 268
			x + w - t, -- 268
			y + h - len, -- 268
			t, -- 268
			len -- 268
		) -- 268
	end -- 259
	dlgCorners() -- 270
	label( -- 271
		layer, -- 271
		FONT_R, -- 271
		26, -- 271
		Color(23, 51, 48, 255), -- 271
		368, -- 271
		210, -- 271
		0, -- 271
		1 -- 271
	).text = "城墙最要紧的，是不能有洞。" -- 271
	label( -- 273
		layer, -- 273
		FONT_R, -- 273
		26, -- 273
		Color(23, 51, 48, 255), -- 273
		368, -- 273
		252, -- 273
		0, -- 273
		1 -- 273
	).text = "一块砖塌了，旁边的一起塌。" -- 273
	local parapet = Sprite("Image/StartUI/parapet.png") -- 277
	parapet.anchor = Vec2(0, 1) -- 278
	parapet.size = Size(W, TOOTH_H + CAP_H) -- 279
	parapet.position = Vec2(0, H - PAR_T) -- 280
	parapet:addTo(layer) -- 281
	local STRIP_W = 2560 -- 284
	local wallA = Sprite("Image/StartUI/wall_strip.png") -- 285
	local wallB = Sprite("Image/StartUI/wall_strip.png") -- 286
	local walls = {wallA, wallB} -- 287
	for ____, w in ipairs(walls) do -- 288
		w.anchor = Vec2(0, 1) -- 289
		w.size = Size(STRIP_W, ROWS * CELL) -- 290
		w.position = Vec2(0, H - WALL_T) -- 291
		w:addTo(layer) -- 292
	end -- 292
	local footLine = block( -- 294
		layer, -- 294
		0, -- 294
		WALL_B, -- 294
		W, -- 294
		2, -- 294
		C_INK -- 294
	) -- 294
	footLine.visible = true -- 295
	footLine.opacity = 0.78 -- 296
	local tray = block( -- 297
		layer, -- 297
		0, -- 297
		FOOT_B, -- 297
		W, -- 297
		H - FOOT_B, -- 297
		C_TRAY -- 297
	) -- 297
	tray.visible = true -- 298
	do -- 298
		local x = 240 -- 301
		while x < W do -- 301
			local seam = block( -- 302
				layer, -- 302
				x, -- 302
				WALL_B + 8, -- 302
				1, -- 302
				H - WALL_B - 8, -- 302
				C_SEAM -- 302
			) -- 302
			seam.visible = true -- 303
			seam.opacity = 0.28 -- 304
			x = x + 320 -- 301
		end -- 301
	end -- 301
	local GAP_POOL = MAX_GAPS * 6 -- 311
	local gapCells = {} -- 312
	do -- 312
		local i = 0 -- 313
		while i < GAP_POOL do -- 313
			gapCells[#gapCells + 1] = block( -- 313
				layer, -- 313
				0, -- 313
				0, -- 313
				CELL, -- 313
				CELL, -- 313
				C_DEEP -- 313
			) -- 313
			i = i + 1 -- 313
		end -- 313
	end -- 313
	local EDGE_POOL = GAP_POOL * 4 -- 316
	local edgePool = {} -- 317
	do -- 317
		local i = 0 -- 318
		while i < EDGE_POOL do -- 318
			local e = block( -- 319
				layer, -- 319
				0, -- 319
				0, -- 319
				1, -- 319
				1, -- 319
				C_INK -- 319
			) -- 319
			e.visible = false -- 320
			edgePool[#edgePool + 1] = e -- 321
			i = i + 1 -- 318
		end -- 318
	end -- 318
	local LIT_POOL = GAP_POOL -- 325
	local litPool = {} -- 326
	do -- 326
		local i = 0 -- 327
		while i < LIT_POOL do -- 327
			local e = block( -- 328
				layer, -- 328
				0, -- 328
				0, -- 328
				1, -- 328
				1, -- 328
				C_PAPER -- 328
			) -- 328
			e.opacity = 0.26 -- 329
			e.visible = false -- 330
			litPool[#litPool + 1] = e -- 331
			i = i + 1 -- 327
		end -- 327
	end -- 327
	local HATCH_POOL = GAP_POOL -- 335
	local hatchPool = {} -- 336
	do -- 336
		local i = 0 -- 337
		while i < HATCH_POOL do -- 337
			local h = Sprite("Image/StartUI/hatch.png") -- 338
			h.anchor = Vec2(0, 1) -- 339
			h.size = Size(CELL, CELL) -- 340
			h.visible = false -- 341
			h:addTo(layer) -- 342
			hatchPool[#hatchPool + 1] = h -- 343
			i = i + 1 -- 337
		end -- 337
	end -- 337
	local hintEdges = {} -- 347
	do -- 347
		local i = 0 -- 348
		while i < 12 do -- 348
			hintEdges[#hintEdges + 1] = block( -- 348
				layer, -- 348
				0, -- 348
				0, -- 348
				1, -- 348
				1, -- 348
				C_VERM -- 348
			) -- 348
			i = i + 1 -- 348
		end -- 348
	end -- 348
	local flashEdges = {} -- 349
	do -- 349
		local i = 0 -- 350
		while i < 4 do -- 350
			flashEdges[#flashEdges + 1] = block( -- 350
				layer, -- 350
				0, -- 350
				0, -- 350
				1, -- 350
				1, -- 350
				C_TEAL -- 350
			) -- 350
			i = i + 1 -- 350
		end -- 350
	end -- 350
	local slots = {} -- 353
	do -- 353
		local i = 0 -- 354
		while i < HAND_N do -- 354
			local s = Sprite("Image/StartUI/slot.png") -- 357
			s.anchor = Vec2(0, 1) -- 358
			s.size = Size(SLOT_W, SLOT_H) -- 359
			s.position = Vec2(HAND_X + i * (SLOT_W + SLOT_GAP), H - SLOT_Y) -- 360
			s:addTo(layer) -- 361
			slots[#slots + 1] = s -- 362
			i = i + 1 -- 354
		end -- 354
	end -- 354
	local handFrame = {} -- 366
	do -- 366
		local i = 0 -- 367
		while i < 4 do -- 367
			local f = block( -- 368
				layer, -- 368
				0, -- 368
				0, -- 368
				1, -- 368
				1, -- 368
				C_TEAL -- 368
			) -- 368
			f.visible = false -- 369
			handFrame[#handFrame + 1] = f -- 370
			i = i + 1 -- 367
		end -- 367
	end -- 367
	local rotBar = block( -- 374
		layer, -- 374
		0, -- 374
		0, -- 374
		1, -- 374
		2, -- 374
		C_TEAL -- 374
	) -- 374
	rotBar.visible = false -- 375
	local chipPool = {} -- 376
	do -- 376
		local i = 0 -- 377
		while i < HAND_N * 4 do -- 377
			local c = Sprite("Image/StartUI/chip.png") -- 378
			c.anchor = Vec2(0, 1) -- 379
			c.size = Size(CW, CW) -- 380
			c.visible = false -- 381
			c:addTo(layer) -- 382
			chipPool[#chipPool + 1] = c -- 383
			i = i + 1 -- 377
		end -- 377
	end -- 377
	local hudName = label( -- 387
		layer, -- 387
		FONT_B, -- 387
		26, -- 387
		C_INK, -- 387
		112, -- 387
		48, -- 387
		0, -- 387
		3 -- 387
	) -- 387
	hudName.text = "砌墙" -- 388
	local hudYi = Sprite("Image/StartUI/seal_yi.png") -- 389
	hudYi.anchor = Vec2(0, 1) -- 390
	hudYi.size = Size(36, 36) -- 391
	hudYi.position = Vec2(64, H - 24) -- 392
	hudYi:addTo(layer) -- 393
	local barBg = block( -- 395
		layer, -- 395
		340, -- 395
		33, -- 395
		540, -- 395
		7, -- 395
		C_SEAM -- 395
	) -- 395
	barBg.visible = true -- 396
	barBg.opacity = 0.43 -- 397
	local barFill = block( -- 398
		layer, -- 398
		340, -- 398
		33, -- 398
		0, -- 398
		7, -- 398
		C_TEAL -- 398
	) -- 398
	barFill.visible = true -- 399
	local barEnd = block( -- 400
		layer, -- 400
		880, -- 400
		28, -- 400
		3, -- 400
		17, -- 400
		C_VERM -- 400
	) -- 400
	barEnd.visible = true -- 401
	local barTickL = block( -- 402
		layer, -- 402
		340, -- 402
		29, -- 402
		1.5, -- 402
		15, -- 402
		C_INK -- 402
	) -- 402
	barTickL.visible = true -- 403
	barTickL.opacity = 0.35 -- 404
	local hudScore = label( -- 406
		layer, -- 406
		FONT_B, -- 406
		36, -- 406
		C_INK, -- 406
		1160, -- 406
		52, -- 406
		1, -- 406
		1 -- 406
	) -- 406
	local hudProg = label( -- 407
		layer, -- 407
		FONT_R, -- 407
		15, -- 407
		C_INK, -- 407
		1160, -- 407
		78, -- 407
		1, -- 407
		0 -- 407
	) -- 407
	hudProg.opacity = 0.5 -- 408
	local SET_X = 1194 -- 413
	local SET_Y = 14 -- 413
	local SET_S = 44 -- 413
	local gearBtn = Sprite("Image/StartUI/gear.png") -- 414
	gearBtn.anchor = Vec2(0, 1) -- 415
	gearBtn.size = Size(SET_S, SET_S) -- 416
	gearBtn.position = Vec2(SET_X, H - SET_Y) -- 417
	gearBtn.visible = false -- 418
	gearBtn:addTo(layer) -- 419
	local PANEL_W = 248 -- 421
	local PANEL_H = 204 -- 421
	local PX = SET_X + SET_S - PANEL_W -- 422
	local PY = SET_Y + SET_S + 10 -- 423
	local panel = Sprite("Image/StartUI/panel.png") -- 425
	panel.anchor = Vec2(0, 1) -- 426
	panel.size = Size(256, 212) -- 427
	panel.position = Vec2(PX - 4, H - (PY - 4)) -- 428
	panel:addTo(layer) -- 429
	local IX = PX + 22 -- 431
	local IW = PANEL_W - 44 -- 431
	local setParts = {} -- 432
	local sliderBg = {} -- 433
	local sliderFill = {} -- 434
	local knobEdge = {} -- 435
	local knobFace = {} -- 436
	local setLabels = {} -- 437
	local function mkSetLabel(size, color, x, y, ax, txt) -- 439
		local lb = label( -- 441
			layer, -- 441
			size >= 16 and FONT_R or FONT_R, -- 441
			size, -- 441
			color, -- 441
			x, -- 441
			y, -- 441
			ax, -- 441
			1 -- 441
		) -- 441
		lb.text = txt -- 442
		setLabels[#setLabels + 1] = lb -- 443
		return lb -- 444
	end -- 439
	local barLabelY = {PY + 30, PY + 96} -- 447
	local barY = {PY + 46, PY + 112} -- 448
	do -- 448
		local i = 0 -- 450
		while i < 2 do -- 450
			mkSetLabel( -- 451
				15, -- 451
				C_INK, -- 451
				IX, -- 451
				barLabelY[i + 1], -- 451
				0, -- 451
				i == 0 and "背景音乐" or "音效" -- 451
			) -- 451
			mkSetLabel( -- 452
				14, -- 452
				C_TEAL, -- 452
				PX + PANEL_W - 22, -- 452
				barLabelY[i + 1], -- 452
				1, -- 452
				"70" -- 452
			) -- 452
			local bg = block( -- 454
				layer, -- 454
				IX, -- 454
				barY[i + 1], -- 454
				IW, -- 454
				6, -- 454
				C_INK -- 454
			) -- 454
			bg.opacity = 0.14 -- 455
			sliderBg[#sliderBg + 1] = bg -- 456
			local fill = block( -- 458
				layer, -- 458
				IX, -- 458
				barY[i + 1], -- 458
				IW, -- 458
				6, -- 458
				C_TEAL -- 458
			) -- 458
			sliderFill[#sliderFill + 1] = fill -- 459
			local ke = block( -- 461
				layer, -- 461
				0, -- 461
				0, -- 461
				12, -- 461
				20, -- 461
				C_INK -- 461
			) -- 461
			knobEdge[#knobEdge + 1] = ke -- 462
			local kf = block( -- 463
				layer, -- 463
				0, -- 463
				0, -- 463
				10, -- 463
				18, -- 463
				C_PAPER -- 463
			) -- 463
			knobFace[#knobFace + 1] = kf -- 464
			i = i + 1 -- 450
		end -- 450
	end -- 450
	local setSep = block( -- 467
		layer, -- 467
		IX, -- 467
		PY + 140, -- 467
		IW, -- 467
		1, -- 467
		C_INK -- 467
	) -- 467
	setSep.opacity = 0.12 -- 468
	local backEdge = block( -- 469
		layer, -- 469
		IX, -- 469
		PY + 152, -- 469
		IW, -- 469
		36, -- 469
		C_INK -- 469
	) -- 469
	backEdge.opacity = 0.7 -- 470
	local backFace = block( -- 471
		layer, -- 471
		IX + 1.6, -- 471
		PY + 153.6, -- 471
		IW - 3.2, -- 471
		33, -- 471
		Color(252, 247, 232, 255) -- 471
	) -- 471
	local backLb = label( -- 473
		layer, -- 473
		FONT_R, -- 473
		16, -- 473
		C_INK, -- 473
		IX + IW / 2, -- 473
		PY + 177, -- 473
		0.5, -- 473
		2 -- 473
	) -- 473
	backLb.text = "返回主菜单" -- 474
	setLabels[#setLabels + 1] = backLb -- 475
	local function setToggle(vis) -- 478
		panel.visible = vis -- 479
		setSep.visible = vis -- 480
		backEdge.visible = vis -- 481
		backFace.visible = vis -- 482
		for ____, x in ipairs(setParts) do -- 483
			x.visible = vis -- 483
		end -- 483
		for ____, x in ipairs(sliderBg) do -- 484
			x.visible = vis -- 484
		end -- 484
		for ____, x in ipairs(sliderFill) do -- 485
			x.visible = vis -- 485
		end -- 485
		for ____, x in ipairs(knobEdge) do -- 486
			x.visible = vis -- 486
		end -- 486
		for ____, x in ipairs(knobFace) do -- 487
			x.visible = vis -- 487
		end -- 487
		for ____, x in ipairs(setLabels) do -- 488
			x.visible = vis -- 488
		end -- 488
	end -- 478
	setToggle(false) -- 490
	local pops = {} -- 496
	local POP_POOL = 6 -- 497
	local popLabels = {} -- 498
	local popShadow = {} -- 499
	do -- 499
		local i = 0 -- 500
		while i < POP_POOL do -- 500
			local sh = label( -- 501
				layer, -- 501
				FONT_B, -- 501
				30, -- 501
				C_INK, -- 501
				0, -- 501
				0, -- 501
				0.5, -- 501
				1 -- 501
			) -- 501
			sh.opacity = 0 -- 502
			popShadow[#popShadow + 1] = sh -- 503
			local lb = label( -- 504
				layer, -- 504
				FONT_B, -- 504
				30, -- 504
				C_VERM, -- 504
				0, -- 504
				0, -- 504
				0.5, -- 504
				1 -- 504
			) -- 504
			lb.outlineColor = C_PAPER -- 505
			lb.outlineWidth = 0.16 -- 506
			lb.opacity = 0 -- 507
			popLabels[#popLabels + 1] = lb -- 508
			i = i + 1 -- 500
		end -- 500
	end -- 500
	local function syncPops() -- 511
		do -- 511
			local i = 0 -- 512
			while i < POP_POOL do -- 512
				do -- 512
					local p = i < #pops and pops[i + 1] or nil -- 513
					if p == nil then -- 513
						popLabels[i + 1].opacity = 0 -- 515
						popShadow[i + 1].opacity = 0 -- 516
						goto __continue87 -- 517
					end -- 517
					local a = math.max(0, p.t / p.dur) -- 519
					local y = p.y - (1 - a) * 34 -- 520
					local al = math.min(1, a * 1.6) -- 521
					popShadow[i + 1].text = "+" .. tostring(p.v) -- 522
					popShadow[i + 1].position = Vec2(p.x + 2, H - y + 30) -- 523
					popShadow[i + 1].opacity = al * 0.6 -- 524
					popLabels[i + 1].text = "+" .. tostring(p.v) -- 525
					popLabels[i + 1].position = Vec2(p.x, H - y + 30) -- 526
					popLabels[i + 1].opacity = al -- 527
				end -- 527
				::__continue87:: -- 527
				i = i + 1 -- 512
			end -- 512
		end -- 512
	end -- 511
	local HINT_RIGHT = 1246 -- 533
	local HINT_CY = 751 -- 533
	local CAPH = 24 -- 533
	local capEdge = {} -- 534
	local capBody = {} -- 535
	local function mkCap(x, w, txt) -- 536
		local e = block( -- 537
			layer, -- 537
			x, -- 537
			HINT_CY - CAPH / 2, -- 537
			w, -- 537
			CAPH, -- 537
			C_INK -- 537
		) -- 537
		e.visible = true -- 538
		e.opacity = 0.58 -- 539
		capEdge[#capEdge + 1] = e -- 540
		local b = block( -- 541
			layer, -- 541
			x + 1.4, -- 541
			HINT_CY - CAPH / 2 + 1.4, -- 541
			w - 2.8, -- 541
			CAPH - 2.8, -- 541
			C_PAPER -- 541
		) -- 541
		b.visible = true -- 542
		b.opacity = 0.72 -- 543
		capBody[#capBody + 1] = b -- 544
		local lb = label( -- 545
			layer, -- 545
			FONT_R, -- 545
			12, -- 545
			C_INK, -- 545
			x + w / 2, -- 545
			HINT_CY + 6, -- 545
			0.5, -- 545
			0 -- 545
		) -- 545
		lb.text = txt -- 546
		return lb -- 547
	end -- 536
	local X0 = HINT_RIGHT - 185 -- 550
	mkCap(X0, 30, "R") -- 551
	local tRot = label( -- 552
		layer, -- 552
		FONT_R, -- 552
		15, -- 552
		C_INK, -- 552
		X0 + 38, -- 552
		HINT_CY + 8, -- 552
		0, -- 552
		1 -- 552
	) -- 552
	tRot.text = "转方向" -- 553
	tRot.opacity = 0.86 -- 554
	mkCap(X0 + 111, 36, "Esc") -- 555
	local tBack = label( -- 556
		layer, -- 556
		FONT_R, -- 556
		15, -- 556
		C_INK, -- 556
		X0 + 155, -- 556
		HINT_CY + 8, -- 556
		0, -- 556
		1 -- 556
	) -- 556
	tBack.text = "放回" -- 557
	tBack.opacity = 0.86 -- 558
	local function syncSet() -- 560
		local vis = showSet and state == "play" -- 561
		if panel.visible ~= vis then -- 561
			setToggle(vis) -- 562
		end -- 562
		if not vis then -- 562
			return -- 563
		end -- 563
		local vals = {audio.bgm, audio.sfx} -- 565
		do -- 565
			local i = 0 -- 566
			while i < 2 do -- 566
				local k = vals[i + 1] -- 567
				local w = math.floor(IW * k + 0.5) -- 568
				show( -- 569
					sliderFill[i + 1], -- 569
					IX, -- 569
					barY[i + 1], -- 569
					math.max(1, w), -- 569
					6 -- 569
				) -- 569
				local hx = IX + w - 5 -- 570
				show( -- 571
					knobEdge[i + 1], -- 571
					hx, -- 571
					barY[i + 1] - 7, -- 571
					12, -- 571
					20 -- 571
				) -- 571
				show( -- 572
					knobFace[i + 1], -- 572
					hx + 1, -- 572
					barY[i + 1] - 6, -- 572
					10, -- 572
					18 -- 572
				) -- 572
				i = i + 1 -- 566
			end -- 566
		end -- 566
		setLabels[2].text = tostring(math.floor(audio.bgm * 100 + 0.5)) -- 574
		setLabels[4].text = tostring(math.floor(audio.sfx * 100 + 0.5)) -- 575
	end -- 560
	local veil = block( -- 579
		layer, -- 579
		0, -- 579
		0, -- 579
		W, -- 579
		H, -- 579
		Color(237, 227, 200, 255) -- 579
	) -- 579
	local burst = Sprite("Image/StartUI/burst.png") -- 580
	burst.anchor = Vec2(0, 1) -- 581
	burst.size = Size(W, 800) -- 582
	burst.position = Vec2(0, H) -- 583
	burst:addTo(layer) -- 584
	local stWall = Sprite("Image/StartUI/ready_wall.png") -- 588
	stWall.anchor = Vec2(0, 1) -- 589
	stWall.size = Size(W, 150) -- 590
	stWall.position = Vec2(0, H) -- 591
	stWall:addTo(layer) -- 592
	local stBeam = block( -- 594
		layer, -- 594
		0, -- 594
		150, -- 594
		W, -- 594
		24, -- 594
		Color(28, 44, 40, 255) -- 594
	) -- 594
	local stBeamTop = block( -- 595
		layer, -- 595
		0, -- 595
		151, -- 595
		W, -- 595
		3, -- 595
		Color(237, 227, 200, 110) -- 595
	) -- 595
	local stBeamLine = block( -- 596
		layer, -- 596
		0, -- 596
		174, -- 596
		W, -- 596
		3, -- 596
		C_INK -- 596
	) -- 596
	local stWz = Sprite("Image/StartUI/face_smile.png") -- 598
	stWz.anchor = Vec2(0, 1) -- 599
	stWz.size = Size(286, 384) -- 600
	stWz.position = Vec2(918, H - 316) -- 601
	stWz:addTo(layer) -- 602
	local stFoot = label( -- 604
		layer, -- 604
		FONT_R, -- 604
		11, -- 604
		Color(36, 73, 70, 105), -- 604
		112, -- 604
		752, -- 604
		0, -- 604
		1.2 -- 604
	) -- 604
	stFoot.text = "永昌堡 · 嘉靖四十年 · 五月" -- 605
	local card = Sprite("Image/StartUI/card.png") -- 607
	card.anchor = Vec2(0, 1) -- 608
	card.size = Size(782, 484) -- 609
	card.position = Vec2(254, H - 160) -- 610
	card:addTo(layer) -- 611
	local sealHe = Sprite("Image/StartUI/seal_he.png") -- 613
	local sealPo = Sprite("Image/StartUI/seal_po.png") -- 614
	for ____, sp in ipairs({sealHe, sealPo}) do -- 615
		sp.anchor = Vec2(0, 1) -- 616
		sp.size = Size(76, 76) -- 617
		sp.position = Vec2(910, H - 196) -- 618
		sp.visible = false -- 619
		sp:addTo(layer) -- 620
	end -- 620
	local function mkEndTitle(file) -- 625
		local sp = Sprite("Image/StartUI/" .. file) -- 626
		sp.anchor = Vec2(0.5, 0.5) -- 627
		sp.size = Size(400, 120) -- 628
		sp.position = Vec2(640, H - 268 - 30 + 60) -- 629
		sp.visible = false -- 630
		sp:addTo(layer) -- 631
		return sp -- 632
	end -- 625
	local endTitleWin = mkEndTitle("lv1_end_win.png") -- 634
	local endTitleLose = mkEndTitle("lv1_end_lose.png") -- 635
	local endScore = label( -- 636
		layer, -- 636
		FONT_B, -- 636
		76, -- 636
		C_INK, -- 636
		640, -- 636
		406, -- 636
		0.5, -- 636
		2 -- 636
	) -- 636
	local endStat = label( -- 637
		layer, -- 637
		FONT_R, -- 637
		18, -- 637
		Color(36, 73, 70, 150), -- 637
		640, -- 637
		448, -- 637
		0.5, -- 637
		1 -- 637
	) -- 637
	local endTip = label( -- 638
		layer, -- 638
		FONT_R, -- 638
		20, -- 638
		Color(36, 73, 70, 200), -- 638
		640, -- 638
		516, -- 638
		0.5, -- 638
		1 -- 638
	) -- 638
	local endRule = block( -- 641
		layer, -- 641
		580, -- 641
		284, -- 641
		120, -- 641
		4, -- 641
		C_VERM -- 641
	) -- 641
	local endLabel = label( -- 642
		layer, -- 642
		FONT_R, -- 642
		14, -- 642
		C_INK, -- 642
		640, -- 642
		326, -- 642
		0.5, -- 642
		7 -- 642
	) -- 642
	endLabel.text = "得　分" -- 643
	endLabel.opacity = 0.58 -- 644
	local endSepLine = block( -- 645
		layer, -- 645
		400, -- 645
		472, -- 645
		480, -- 645
		1, -- 645
		C_INK -- 645
	) -- 645
	endSepLine.opacity = 0.16 -- 646
	local endSepRed = block( -- 647
		layer, -- 647
		618, -- 647
		471, -- 647
		44, -- 647
		3, -- 647
		C_VERM -- 647
	) -- 647
	local stTitle = label( -- 650
		layer, -- 650
		FONT_B, -- 650
		82, -- 650
		C_INK, -- 650
		106, -- 650
		292, -- 650
		0, -- 650
		16 -- 650
	) -- 650
	stTitle.text = "砌墙" -- 651
	local stYi = Sprite("Image/StartUI/seal_yi.png") -- 652
	stYi.anchor = Vec2(0, 1) -- 653
	stYi.size = Size(36, 36) -- 654
	stYi.position = Vec2(112, H - 210) -- 655
	stYi:addTo(layer) -- 656
	local stQian = label( -- 657
		layer, -- 657
		FONT_B, -- 657
		14, -- 657
		Color(36, 73, 70, 140), -- 657
		160, -- 657
		220, -- 657
		0, -- 657
		4 -- 657
	) -- 657
	stQian.text = "关 前" -- 658
	local stRule = block( -- 659
		layer, -- 659
		112, -- 659
		396, -- 659
		128, -- 659
		4, -- 659
		C_VERM -- 659
	) -- 659
	local stSub = label( -- 660
		layer, -- 660
		FONT_B, -- 660
		23, -- 660
		Color(36, 73, 70, 225), -- 660
		112, -- 660
		430, -- 660
		0, -- 660
		1.4 -- 660
	) -- 660
	stSub.text = "城墙六行，缺处待补" -- 661
	local stSep = block( -- 662
		layer, -- 662
		112, -- 662
		492, -- 662
		448, -- 662
		1, -- 662
		C_INK -- 662
	) -- 662
	stSep.opacity = 0.3 -- 663
	local stLine1 = label( -- 664
		layer, -- 664
		FONT_R, -- 664
		16, -- 664
		Color(36, 73, 70, 190), -- 664
		112, -- 664
		524, -- 664
		0, -- 664
		0.8 -- 664
	) -- 664
	stLine1.text = "墙在走。手上有五块石头，把对的形状转到对的朝向，嵌进去。" -- 665
	local stLine2 = label( -- 666
		layer, -- 666
		FONT_R, -- 666
		16, -- 666
		Color(36, 73, 70, 190), -- 666
		112, -- 666
		556, -- 666
		0, -- 666
		0.6 -- 666
	) -- 666
	stLine2.text = "补满 10 个洞，这段墙就合上了。漏掉一个，就守不住。" -- 667
	local stSpace = label( -- 668
		layer, -- 668
		FONT_R, -- 668
		13, -- 668
		C_INK, -- 668
		384, -- 668
		642, -- 668
		0, -- 668
		1.6 -- 668
	) -- 668
	stSpace.text = "点任意处 / 空格" -- 669
	stSpace.opacity = 0.5 -- 670
	local function mkBtn() -- 677
		local shadow = block( -- 678
			layer, -- 678
			0, -- 678
			0, -- 678
			1, -- 678
			1, -- 678
			Color(36, 73, 70, 235) -- 678
		) -- 678
		local body = Sprite("Image/StartUI/btn.png") -- 679
		body.anchor = Vec2(0, 1) -- 680
		body.size = Size(1, 1) -- 681
		body.position = Vec2(0, H) -- 682
		body.visible = false -- 683
		body:addTo(layer) -- 684
		local t = label( -- 685
			layer, -- 685
			FONT_B, -- 685
			22, -- 685
			C_INK, -- 685
			0, -- 685
			0, -- 685
			0.5, -- 685
			6 -- 685
		) -- 685
		return { -- 686
			shadow = shadow, -- 686
			body = body, -- 686
			text = t, -- 686
			x = 0, -- 686
			y = 0, -- 686
			w = 240, -- 686
			h = 58, -- 686
			kind = "" -- 686
		} -- 686
	end -- 677
	local btn = mkBtn() -- 688
	local function placeBtn(b, x, y, w, h, kind) -- 690
		b.x = x -- 691
		b.y = y -- 691
		b.w = w -- 691
		b.h = h -- 691
		b.kind = kind -- 691
		b.shadow.visible = true -- 692
		b.body.visible = true -- 692
		b.text.visible = true -- 692
	end -- 690
	local function hideBtn(b) -- 694
		b.shadow.visible = false -- 695
		b.body.visible = false -- 695
		b.text.visible = false -- 695
		b.kind = "" -- 696
	end -- 694
	local function syncBtn(b, hover, press, dt) -- 698
		if not b.body.visible then -- 698
			return -- 699
		end -- 699
		local target = press and 6 or (hover and 3 or 0) -- 701
		btnOff = btnOff + (target - btnOff) * math.min(1, dt * 22) -- 702
		if math.abs(target - btnOff) < 0.08 then -- 702
			btnOff = target -- 703
		end -- 703
		local off = btnOff -- 704
		show( -- 705
			b.shadow, -- 705
			b.x + 6, -- 705
			b.y + 6, -- 705
			b.w, -- 705
			b.h -- 705
		) -- 705
		b.body.color = hover and C_INK or (state == "ready" and Color(236, 190, 176, 255) or Color(255, 255, 255, 255)) -- 706
		show( -- 708
			b.body, -- 708
			b.x + off, -- 708
			b.y + off, -- 708
			b.w, -- 708
			b.h -- 708
		) -- 708
		b.text.color = hover and Color(252, 247, 232, 245) or C_INK -- 709
		b.text.position = Vec2(b.x + off + b.w / 2, H - (b.y + off + b.h / 2 - 11)) -- 710
	end -- 698
	local readyT = 0 -- 716
	local function syncReady(dt) -- 718
		if state ~= "ready" then -- 718
			if readyT > 0 then -- 718
				readyT = 0 -- 721
				stWall.position = Vec2(0, H) -- 722
				stWz.position = Vec2(918, H - 316) -- 723
				stTitle.position = Vec2(106, H - 292) -- 724
				stTitle.opacity = 1 -- 725
				stYi.opacity = 1 -- 726
				stYi.scaleX = 1 -- 726
				stYi.scaleY = 1 -- 726
				stSub.opacity = 1 -- 727
				stLine1.opacity = 1 -- 727
				stLine2.opacity = 1 -- 727
				stSpace.opacity = 0.5 -- 728
				stQian.opacity = 1 -- 728
				stFoot.opacity = 1 -- 728
				stSep.opacity = 0.3 -- 729
				show( -- 730
					stRule, -- 730
					112, -- 730
					396, -- 730
					128, -- 730
					4 -- 730
				) -- 730
			end -- 730
			return -- 732
		end -- 732
		readyT = readyT + dt -- 735
		local function ease(t0, dur) -- 736
			local k = math.min( -- 737
				1, -- 737
				math.max(0, (readyT - t0) / dur) -- 737
			) -- 737
			return 1 - (1 - k) ^ 3 -- 738
		end -- 736
		local aWall = ease(0.04, 0.48) -- 741
		stWall.position = Vec2(0, H - 26 * (1 - aWall)) -- 742
		local aWz = ease(0.18, 0.58) -- 744
		stWz.position = Vec2(918 + 72 * (1 - aWz), H - 316) -- 745
		local aYi = ease(0.22, 0.24) -- 747
		stYi.opacity = aYi -- 748
		local kYi = 1 + 1.3 * (1 - aYi) -- 749
		stYi.scaleX = kYi -- 750
		stYi.scaleY = kYi -- 750
		stQian.opacity = ease(0.3, 0.3) -- 751
		local aTitle = ease(0.42, 0.48) -- 753
		stTitle.opacity = aTitle -- 754
		stTitle.position = Vec2(106 + 42 * (1 - aTitle), H - 292) -- 755
		local aRule = ease(0.68, 0.4) -- 757
		show( -- 758
			stRule, -- 758
			112, -- 758
			396, -- 758
			math.max(1, 128 * aRule), -- 758
			4 -- 758
		) -- 758
		stSub.opacity = ease(0.84, 0.42) -- 760
		stSep.opacity = 0.3 * ease(0.98, 0.4) -- 761
		stLine1.opacity = ease(1.06, 0.42) -- 762
		stLine2.opacity = ease(1.16, 0.42) -- 763
		stSpace.opacity = 0.5 * ease(1.34, 0.42) -- 764
		stFoot.opacity = ease(1.44, 0.42) -- 765
		if btn.body.visible then -- 765
			local aBtn = ease(1.28, 0.42) -- 768
			btn.body.opacity = aBtn -- 769
			btn.shadow.opacity = aBtn * 0.92 -- 770
			btn.text.opacity = aBtn -- 771
		end -- 771
	end -- 718
	state = "ready" -- 776
	local shakeT = 0 -- 777
	local shakeTarget = -1 -- 777
	local flashGap = nil -- 778
	local hintOn = true -- 779
	showSet = false -- 780
	audio = {bgm = 0.7, sfx = 0.8} -- 781
	local gaps = {} -- 782
	local hand = {} -- 783
	local bag = {} -- 784
	local held = nil -- 785
	local speedBase = V0 -- 786
	local score = 0 -- 787
	local filled = 0 -- 787
	local timeouts = 0 -- 787
	local rotLockT = 0 -- 787
	local rotCount = 0 -- 787
	local spawnTimer = 1.1 -- 788
	local scrollX = 0 -- 789
	local timeAll = 0 -- 790
	local faceHold = 0 -- 790
	local debugHold = false -- 791
	local function rnd() -- 793
		return math.random() -- 793
	end -- 793
	local function nextFromBag() -- 795
		if #bag == 0 then -- 795
			local b = {} -- 797
			do -- 797
				local i = 0 -- 798
				while i < #KEYS do -- 798
					b[#b + 1] = KEYS[i + 1] -- 798
					i = i + 1 -- 798
				end -- 798
			end -- 798
			do -- 798
				local i = #b - 1 -- 799
				while i > 0 do -- 799
					local j = math.floor(rnd() * (i + 1)) -- 800
					local t = b[i + 1] -- 801
					b[i + 1] = b[j + 1] -- 801
					b[j + 1] = t -- 801
					i = i - 1 -- 799
				end -- 799
			end -- 799
			bag = b -- 803
		end -- 803
		return table.remove(bag) -- 805
	end -- 795
	local function randVi(shape, easy) -- 807
		local n = #VARIANTS[shape] -- 808
		return easy and 0 or math.floor(rnd() * n) -- 809
	end -- 807
	local function drawCard() -- 811
		local shape = nextFromBag() -- 812
		return { -- 813
			shape = shape, -- 813
			vi = randVi(shape, filled < EASY_GAPS) -- 813
		} -- 813
	end -- 811
	local function curCol(g, c) -- 816
		return math.floor(g.x / CELL + 0.5) + c -- 816
	end -- 816
	local function occupied() -- 818
		local s = {} -- 819
		for ____, g in ipairs(gaps) do -- 820
			for ____, cell in ipairs(g.cells) do -- 821
				s[(tostring(curCol(g, cell[1])) .. ",") .. tostring(cell[2])] = true -- 822
			end -- 822
		end -- 822
		return s -- 825
	end -- 818
	local SEAM_SEP = 1 -- 828
	local function spawnGap() -- 830
		if #hand == 0 then -- 830
			return false -- 831
		end -- 831
		local easy = filled < EASY_GAPS -- 832
		local owned = {} -- 834
		for ____, c in ipairs(hand) do -- 835
			if __TS__ArrayIndexOf(owned, c.shape) < 0 then -- 835
				owned[#owned + 1] = c.shape -- 836
			end -- 836
		end -- 836
		local lastShape = #gaps > 0 and gaps[#gaps].shape or "" -- 838
		local pool = {} -- 839
		for ____, s in ipairs(owned) do -- 840
			if s ~= lastShape then -- 840
				pool[#pool + 1] = s -- 840
			end -- 840
		end -- 840
		if #pool == 0 then -- 840
			pool = owned -- 841
		end -- 841
		local shape = pool[math.floor(rnd() * #pool) + 1] -- 842
		local vs = VARIANTS[shape] -- 844
		local vi = easy and 0 or math.floor(rnd() * #vs) -- 845
		local v = vs[vi + 1] -- 846
		local taken = occupied() -- 848
		local baseCol = -v.w -- 849
		local rs = {} -- 850
		do -- 850
			local r = 0 -- 851
			while r <= ROWS - v.h do -- 851
				rs[#rs + 1] = r -- 851
				r = r + 1 -- 851
			end -- 851
		end -- 851
		do -- 851
			local i = #rs - 1 -- 852
			while i > 0 do -- 852
				local j = math.floor(rnd() * (i + 1)) -- 853
				local t = rs[i + 1] -- 854
				rs[i + 1] = rs[j + 1] -- 854
				rs[j + 1] = t -- 854
				i = i - 1 -- 852
			end -- 852
		end -- 852
		local function colClash(colBase) -- 857
			for ____, g in ipairs(gaps) do -- 858
				local gc = math.floor(g.x / CELL + 0.5) -- 859
				if colBase < gc + g.w + SEAM_SEP and gc < colBase + v.w + SEAM_SEP then -- 859
					return true -- 860
				end -- 860
			end -- 860
			return false -- 862
		end -- 857
		do -- 857
			local dx = 0 -- 865
			while dx >= -10 do -- 865
				for ____, r0 in ipairs(rs) do -- 866
					do -- 866
						local colBase = baseCol + dx -- 867
						if colClash(colBase) then -- 867
							goto __continue143 -- 868
						end -- 868
						local cells = {} -- 869
						local bad = false -- 870
						for ____, cell in ipairs(v.cells) do -- 871
							local c = cell[1] -- 872
							local r = cell[2] + r0 -- 872
							if taken[(tostring(colBase + c) .. ",") .. tostring(r)] then -- 872
								bad = true -- 873
								break -- 873
							end -- 873
							cells[#cells + 1] = {c, r} -- 874
						end -- 874
						if bad then -- 874
							goto __continue143 -- 876
						end -- 876
						gaps[#gaps + 1] = { -- 877
							shape = shape, -- 878
							vi = vi, -- 878
							ck = v.ck, -- 878
							w = v.w, -- 878
							h = v.h, -- 878
							cells = cells, -- 879
							r0 = r0, -- 879
							x = colBase * CELL, -- 879
							age = 0, -- 879
							id = rnd() -- 879
						} -- 879
						return true -- 881
					end -- 881
					::__continue143:: -- 881
				end -- 881
				dx = dx - 1 -- 865
			end -- 865
		end -- 865
		return false -- 884
	end -- 830
	local function refillCard(i) -- 887
		hand[i + 1] = drawCard() -- 888
		for ____, g in ipairs(gaps) do -- 889
			local has = false -- 890
			for ____, c in ipairs(hand) do -- 891
				if c.shape == g.shape then -- 891
					has = true -- 891
					break -- 891
				end -- 891
			end -- 891
			if not has then -- 891
				hand[i + 1] = { -- 893
					shape = g.shape, -- 893
					vi = randVi(g.shape, filled < EASY_GAPS) -- 893
				} -- 893
				break -- 894
			end -- 894
		end -- 894
	end -- 887
	local function reset() -- 899
		gaps = {} -- 900
		hand = {} -- 900
		bag = {} -- 900
		held = nil -- 900
		speedBase = V0 -- 901
		score = 0 -- 901
		filled = 0 -- 901
		timeouts = 0 -- 901
		rotLockT = 0 -- 902
		rotCount = 0 -- 902
		spawnTimer = 1.1 -- 902
		timeAll = 0 -- 902
		faceHold = 0 -- 902
		faceCur = 0 -- 903
		pops = {} -- 904
		shakeT = 0 -- 904
		shakeTarget = -1 -- 904
		flashGap = nil -- 904
		showSet = false -- 904
		do -- 904
			local i = 0 -- 905
			while i < HAND_N do -- 905
				hand[#hand + 1] = drawCard() -- 905
				i = i + 1 -- 905
			end -- 905
		end -- 905
		state = "play" -- 906
	end -- 899
	reset() -- 909
	state = startPhase ~= nil and startPhase or "ready" -- 910
	if startPhase == "hold" then -- 910
		state = "play" -- 912
		debugHold = true -- 912
	end -- 912
	if startPhase == "settings" then -- 912
		state = "play" -- 913
		showSet = true -- 913
	end -- 913
	if startPhase == "pops" then -- 913
		state = "play" -- 915
		pops[#pops + 1] = { -- 916
			x = 640, -- 916
			y = 470, -- 916
			v = 186, -- 916
			t = 6, -- 916
			dur = 6 -- 916
		} -- 916
		pops[#pops + 1] = { -- 917
			x = 420, -- 917
			y = 520, -- 917
			v = 92, -- 917
			t = 6, -- 917
			dur = 6 -- 917
		} -- 917
	end -- 917
	local function syncGaps() -- 921
		local function shakeOf(g) -- 923
			return shakeT > 0 and shakeTarget == g.id and math.sin(shakeT * 90) * 6 or 0 -- 924
		end -- 923
		local k = 0 -- 926
		local e = 0 -- 926
		local l = 0 -- 926
		for ____, g in ipairs(gaps) do -- 928
			local sh = shakeOf(g) -- 929
			local occ = {} -- 932
			for ____, c in ipairs(g.cells) do -- 933
				occ[(tostring(c[1]) .. ",") .. tostring(c[2])] = true -- 933
			end -- 933
			for ____, cell in ipairs(g.cells) do -- 935
				if k >= GAP_POOL then -- 935
					break -- 936
				end -- 936
				local cx = g.x + cell[1] * CELL + sh -- 937
				local cy = WALL_T + cell[2] * CELL -- 938
				local function has(dc, dr) -- 939
					return occ[(tostring(cell[1] + dc) .. ",") .. tostring(cell[2] + dr)] == true -- 940
				end -- 939
				show( -- 942
					gapCells[k + 1], -- 942
					cx, -- 942
					cy, -- 942
					CELL, -- 942
					CELL -- 942
				) -- 942
				k = k + 1 -- 943
				if e < EDGE_POOL then -- 943
					if not has(0, -1) then -- 943
						local ____e_0 = e -- 943
						e = ____e_0 + 1 -- 947
						show( -- 947
							edgePool[____e_0 + 1], -- 947
							cx, -- 947
							cy - 1.5, -- 947
							CELL, -- 947
							3 -- 947
						) -- 947
					end -- 947
					if not has(0, 1) and e < EDGE_POOL then -- 947
						local ____e_1 = e -- 947
						e = ____e_1 + 1 -- 948
						show( -- 948
							edgePool[____e_1 + 1], -- 948
							cx, -- 948
							cy + CELL - 1.5, -- 948
							CELL, -- 948
							3 -- 948
						) -- 948
					end -- 948
					if not has(-1, 0) and e < EDGE_POOL then -- 948
						local ____e_2 = e -- 948
						e = ____e_2 + 1 -- 949
						show( -- 949
							edgePool[____e_2 + 1], -- 949
							cx - 1.5, -- 949
							cy, -- 949
							3, -- 949
							CELL -- 949
						) -- 949
					end -- 949
					if not has(1, 0) and e < EDGE_POOL then -- 949
						local ____e_3 = e -- 949
						e = ____e_3 + 1 -- 950
						show( -- 950
							edgePool[____e_3 + 1], -- 950
							cx + CELL - 1.5, -- 950
							cy, -- 950
							3, -- 950
							CELL -- 950
						) -- 950
					end -- 950
				end -- 950
				if not has(0, -1) and l < LIT_POOL then -- 950
					local ____l_4 = l -- 950
					l = ____l_4 + 1 -- 955
					show( -- 955
						litPool[____l_4 + 1], -- 955
						cx, -- 955
						cy + 2, -- 955
						CELL, -- 955
						4 -- 955
					) -- 955
				end -- 955
			end -- 955
		end -- 955
		do -- 955
			local i = k -- 959
			while i < GAP_POOL do -- 959
				hide(gapCells[i + 1]) -- 959
				i = i + 1 -- 959
			end -- 959
		end -- 959
		do -- 959
			local i = e -- 960
			while i < EDGE_POOL do -- 960
				hide(edgePool[i + 1]) -- 960
				i = i + 1 -- 960
			end -- 960
		end -- 960
		do -- 960
			local i = l -- 961
			while i < LIT_POOL do -- 961
				hide(litPool[i + 1]) -- 961
				i = i + 1 -- 961
			end -- 961
		end -- 961
		local hit = nil -- 964
		if hintOn and state == "play" and held ~= nil then -- 964
			local hv = VARIANTS[held.shape][held.vi + 1] -- 966
			for ____, g in ipairs(gaps) do -- 967
				if g.ck == hv.ck then -- 967
					hit = g -- 967
					break -- 967
				end -- 967
			end -- 967
		end -- 967
		local hk = 0 -- 970
		if hit ~= nil then -- 970
			local breath = 0.78 + 0.22 * (0.5 + 0.5 * math.sin(timeAll * 6)) -- 972
			local sh = shakeOf(hit) -- 973
			for ____, cell in ipairs(hit.cells) do -- 976
				if hk >= HATCH_POOL then -- 976
					break -- 977
				end -- 977
				local ____hk_5 = hk -- 977
				hk = ____hk_5 + 1 -- 978
				local h = hatchPool[____hk_5 + 1] -- 978
				show( -- 979
					h, -- 979
					hit.x + cell[1] * CELL + sh, -- 979
					WALL_T + cell[2] * CELL, -- 979
					CELL, -- 979
					CELL -- 979
				) -- 979
				h.opacity = 0.2 * breath -- 980
			end -- 980
			local x0 = hit.x - 10 + sh -- 984
			local y0 = WALL_T + hit.r0 * CELL - 10 -- 985
			local w0 = hit.w * CELL + 20 -- 986
			local h0 = hit.h * CELL + 20 -- 987
			local t = 3.2 -- 988
			do -- 988
				local i = 0 -- 989
				while i < 4 do -- 989
					hintEdges[i + 1].opacity = breath -- 989
					i = i + 1 -- 989
				end -- 989
			end -- 989
			show( -- 990
				hintEdges[1], -- 990
				x0, -- 990
				y0, -- 990
				w0, -- 990
				t -- 990
			) -- 990
			show( -- 991
				hintEdges[2], -- 991
				x0, -- 991
				y0 + h0 - t, -- 991
				w0, -- 991
				t -- 991
			) -- 991
			show( -- 992
				hintEdges[3], -- 992
				x0, -- 992
				y0, -- 992
				t, -- 992
				h0 -- 992
			) -- 992
			show( -- 993
				hintEdges[4], -- 993
				x0 + w0 - t, -- 993
				y0, -- 993
				t, -- 993
				h0 -- 993
			) -- 993
		else -- 993
			do -- 993
				local i = 0 -- 995
				while i < 4 do -- 995
					hide(hintEdges[i + 1]) -- 995
					i = i + 1 -- 995
				end -- 995
			end -- 995
		end -- 995
		do -- 995
			local i = hk -- 997
			while i < HATCH_POOL do -- 997
				hide(hatchPool[i + 1]) -- 997
				i = i + 1 -- 997
			end -- 997
		end -- 997
		local ni = 4 -- 1001
		for ____, g in ipairs(gaps) do -- 1002
			do -- 1002
				if g == hit or g.age >= 0.9 then -- 1002
					goto __continue200 -- 1003
				end -- 1003
				if ni + 3 >= #hintEdges then -- 1003
					break -- 1004
				end -- 1004
				local a = 1 - g.age / 0.9 -- 1005
				local sh = shakeOf(g) -- 1006
				local x0 = g.x - 7 + sh -- 1007
				local y0 = WALL_T + g.r0 * CELL - 7 -- 1008
				local w0 = g.w * CELL + 14 -- 1009
				local h0 = g.h * CELL + 14 -- 1010
				do -- 1010
					local i = ni -- 1011
					while i < ni + 4 do -- 1011
						hintEdges[i + 1].opacity = 0.8 * a -- 1011
						i = i + 1 -- 1011
					end -- 1011
				end -- 1011
				show( -- 1012
					hintEdges[ni + 1], -- 1012
					x0, -- 1012
					y0, -- 1012
					w0, -- 1012
					2.4 -- 1012
				) -- 1012
				show( -- 1013
					hintEdges[ni + 1 + 1], -- 1013
					x0, -- 1013
					y0 + h0 - 2.4, -- 1013
					w0, -- 1013
					2.4 -- 1013
				) -- 1013
				show( -- 1014
					hintEdges[ni + 2 + 1], -- 1014
					x0, -- 1014
					y0, -- 1014
					2.4, -- 1014
					h0 -- 1014
				) -- 1014
				show( -- 1015
					hintEdges[ni + 3 + 1], -- 1015
					x0 + w0 - 2.4, -- 1015
					y0, -- 1015
					2.4, -- 1015
					h0 -- 1015
				) -- 1015
				ni = ni + 4 -- 1016
			end -- 1016
			::__continue200:: -- 1016
		end -- 1016
		do -- 1016
			local i = ni -- 1018
			while i < #hintEdges do -- 1018
				hide(hintEdges[i + 1]) -- 1018
				i = i + 1 -- 1018
			end -- 1018
		end -- 1018
		if flashGap ~= nil and flashGap.t > 0 then -- 1018
			local a = flashGap.t / 0.3 -- 1022
			local col = flashGap.ok and C_TEAL or C_VERM -- 1023
			local x0 = flashGap.x - 4 -- 1024
			local y0 = flashGap.y - 4 -- 1024
			local w0 = flashGap.w + 8 -- 1025
			local h0 = flashGap.h + 8 -- 1025
			do -- 1025
				local i = 0 -- 1026
				while i < 4 do -- 1026
					flashEdges[i + 1].color = col -- 1026
					flashEdges[i + 1].opacity = a -- 1026
					i = i + 1 -- 1026
				end -- 1026
			end -- 1026
			show( -- 1027
				flashEdges[1], -- 1027
				x0, -- 1027
				y0, -- 1027
				w0, -- 1027
				4 -- 1027
			) -- 1027
			show( -- 1028
				flashEdges[2], -- 1028
				x0, -- 1028
				y0 + h0 - 4, -- 1028
				w0, -- 1028
				4 -- 1028
			) -- 1028
			show( -- 1029
				flashEdges[3], -- 1029
				x0, -- 1029
				y0, -- 1029
				4, -- 1029
				h0 -- 1029
			) -- 1029
			show( -- 1030
				flashEdges[4], -- 1030
				x0 + w0 - 4, -- 1030
				y0, -- 1030
				4, -- 1030
				h0 -- 1030
			) -- 1030
		else -- 1030
			for ____, f in ipairs(flashEdges) do -- 1032
				hide(f) -- 1032
			end -- 1032
		end -- 1032
	end -- 921
	local function syncHand() -- 1036
		local hi = held == nil and -1 or __TS__ArrayIndexOf(hand, held) -- 1037
		local baseK = state == "play" and 1 or (state == "ready" and 0.22 or 0) -- 1038
		local k = 0 -- 1039
		do -- 1039
			local i = 0 -- 1041
			while i < #hand do -- 1041
				local card = hand[i + 1] -- 1042
				local v = VARIANTS[card.shape][card.vi + 1] -- 1043
				local sx = HAND_X + i * (SLOT_W + SLOT_GAP) -- 1044
				local bx = 99 -- 1047
				local by = 99 -- 1047
				local ex = -99 -- 1047
				local ey = -99 -- 1047
				for ____, c in ipairs(v.cells) do -- 1048
					if c[1] < bx then -- 1048
						bx = c[1] -- 1049
					end -- 1049
					if c[1] > ex then -- 1049
						ex = c[1] -- 1050
					end -- 1050
					if c[2] < by then -- 1050
						by = c[2] -- 1051
					end -- 1051
					if c[2] > ey then -- 1051
						ey = c[2] -- 1052
					end -- 1052
				end -- 1052
				local bw = ex - bx + 1 -- 1054
				local bh = ey - by + 1 -- 1054
				local ox = sx + (SLOT_W - bw * CW) / 2 -- 1055
				local oy = SLOT_Y + (SLOT_H - bh * CW) / 2 -- 1056
				local lift = i == hi and 14 or 0 -- 1057
				local lit = i == hi -- 1058
				local dimK = baseK * (hi >= 0 and not lit and 0.42 or 1) -- 1059
				slots[i + 1].opacity = baseK -- 1061
				do -- 1061
					local n = 0 -- 1063
					while n < 4 do -- 1063
						local s = chipPool[k + 1] -- 1064
						k = k + 1 -- 1065
						if n < #v.cells then -- 1065
							local c = v.cells[n + 1] -- 1067
							show( -- 1068
								s, -- 1068
								ox + (c[1] - bx) * CW, -- 1068
								oy + (c[2] - by) * CW - lift, -- 1068
								CW, -- 1068
								CW -- 1068
							) -- 1068
							s.color = lit and Color(255, 250, 238, 255) or Color(255, 255, 255, 255) -- 1069
							s.opacity = dimK -- 1070
						else -- 1070
							hide(s) -- 1072
						end -- 1072
						n = n + 1 -- 1063
					end -- 1063
				end -- 1063
				i = i + 1 -- 1041
			end -- 1041
		end -- 1041
		do -- 1041
			local i = k -- 1076
			while i < #chipPool do -- 1076
				hide(chipPool[i + 1]) -- 1076
				i = i + 1 -- 1076
			end -- 1076
		end -- 1076
		if hi >= 0 and hi < #hand then -- 1076
			local v = VARIANTS[hand[hi + 1].shape][hand[hi + 1].vi + 1] -- 1080
			local sx = HAND_X + hi * (SLOT_W + SLOT_GAP) -- 1081
			local ox = sx + (SLOT_W - v.w * CW) / 2 -- 1082
			local oy = SLOT_Y + (SLOT_H - v.h * CW) / 2 - 14 -- 1083
			local fw = v.w * CW -- 1084
			local fh = v.h * CW -- 1084
			local t = 4 -- 1084
			for ____, f in ipairs(handFrame) do -- 1085
				f.opacity = baseK -- 1085
			end -- 1085
			show( -- 1086
				handFrame[1], -- 1086
				ox - t, -- 1086
				oy - t, -- 1086
				fw + t * 2, -- 1086
				t -- 1086
			) -- 1086
			show( -- 1087
				handFrame[2], -- 1087
				ox - t, -- 1087
				oy + fh, -- 1087
				fw + t * 2, -- 1087
				t -- 1087
			) -- 1087
			show( -- 1088
				handFrame[3], -- 1088
				ox - t, -- 1088
				oy - t, -- 1088
				t, -- 1088
				fh + t * 2 -- 1088
			) -- 1088
			show( -- 1089
				handFrame[4], -- 1089
				ox + fw, -- 1089
				oy - t, -- 1089
				t, -- 1089
				fh + t * 2 -- 1089
			) -- 1089
		else -- 1089
			for ____, f in ipairs(handFrame) do -- 1091
				hide(f) -- 1091
			end -- 1091
		end -- 1091
		if held ~= nil and rotLockT > 0 and state == "play" and hi >= 0 then -- 1091
			local r = rotLockT / ROT_LOCK -- 1096
			show( -- 1097
				rotBar, -- 1097
				HAND_X + hi * (SLOT_W + SLOT_GAP), -- 1097
				SLOT_Y - 3, -- 1097
				math.floor(SLOT_W * r + 0.5), -- 1098
				2 -- 1098
			) -- 1098
			rotBar.opacity = 0.55 * r -- 1099
		else -- 1099
			hide(rotBar) -- 1101
		end -- 1101
	end -- 1036
	local function syncHud() -- 1105
		hudScore.text = tostring(math.floor(score + 0.5)) -- 1106
		hudProg.text = ((("已补 " .. tostring(filled)) .. " / ") .. tostring(GAPS_TO_WIN)) .. " 洞" -- 1107
		local r = math.min(1, filled / GAPS_TO_WIN) -- 1108
		if r > 0.001 then -- 1108
			show( -- 1109
				barFill, -- 1109
				340, -- 1109
				33, -- 1109
				math.floor(math.max(2, 540 * r) + 0.5), -- 1109
				7 -- 1109
			) -- 1109
		else -- 1109
			hide(barFill) -- 1109
		end -- 1109
	end -- 1105
	local function syncWall() -- 1113
		local off = scrollX - math.floor(scrollX / STRIP_W) * STRIP_W -- 1114
		walls[1].position = Vec2(off - STRIP_W, H - WALL_T) -- 1115
		walls[2].position = Vec2(off, H - WALL_T) -- 1116
	end -- 1113
	local function setFace(i, hold) -- 1119
		faceCur = i -- 1119
		faceHold = hold -- 1119
	end -- 1119
	local function faceIdx(k) -- 1120
		local i = __TS__ArrayIndexOf(FACE_LIST, k) -- 1121
		return i < 0 and 0 or i -- 1122
	end -- 1120
	local function syncScreens() -- 1126
		local startOn = state == "ready" -- 1127
		local endOn = state == "win" or state == "over" -- 1128
		local playOn = state == "play" -- 1129
		veil.visible = startOn or endOn -- 1131
		veil.opacity = endOn and 0.995 or (startOn and 1 or 0.985) -- 1132
		burst.visible = startOn or endOn -- 1133
		burst.opacity = startOn and 0.13 or (state == "win" and 0.21 or 0.1) -- 1134
		burst.position = Vec2(0, H - (startOn and -36 or -30)) -- 1135
		card.visible = endOn -- 1137
		sealHe.visible = endOn and state == "win" -- 1138
		sealPo.visible = endOn and state == "over" -- 1139
		endTitleWin.visible = false -- 1140
		endTitleLose.visible = false -- 1141
		endScore.visible = endOn -- 1142
		endStat.visible = endOn -- 1143
		endTip.visible = endOn -- 1144
		endRule.visible = endOn -- 1145
		endLabel.visible = endOn -- 1146
		endSepLine.visible = endOn -- 1147
		endSepRed.visible = endOn -- 1148
		stTitle.visible = startOn -- 1150
		stYi.visible = startOn -- 1151
		stSub.visible = startOn -- 1152
		stRule.visible = startOn -- 1153
		stLine1.visible = startOn -- 1154
		stLine2.visible = startOn -- 1155
		stSpace.visible = startOn -- 1156
		stWall.visible = startOn -- 1157
		stBeam.visible = startOn -- 1158
		stBeamTop.visible = startOn -- 1159
		stBeamLine.visible = startOn -- 1160
		stWz.visible = startOn -- 1161
		stFoot.visible = startOn -- 1162
		stSep.visible = startOn -- 1163
		stQian.visible = startOn -- 1164
		for ____, s in ipairs(gapCells) do -- 1167
			s.opacity = playOn and 1 or (endOn and 0 or 1) -- 1167
		end -- 1167
		for ____, s in ipairs(faces) do -- 1169
			s.opacity = s == faces[faceCur + 1] and not endOn and 1 or 0 -- 1169
		end -- 1169
		dlgBox.visible = playOn -- 1170
		dlgName.visible = playOn -- 1171
		dlgBar.visible = playOn -- 1172
		for ____, c in ipairs(dlgCorner) do -- 1173
			c.visible = playOn -- 1173
		end -- 1173
		if startOn then -- 1173
			placeBtn( -- 1176
				btn, -- 1176
				112, -- 1176
				612, -- 1176
				240, -- 1176
				60, -- 1176
				"start" -- 1176
			) -- 1176
			btn.text.text = "开　始" -- 1177
		elseif state == "win" then -- 1177
			placeBtn( -- 1179
				btn, -- 1179
				520, -- 1179
				550, -- 1179
				240, -- 1179
				56, -- 1179
				"next" -- 1179
			) -- 1179
			btn.text.text = "下一关" -- 1180
		elseif state == "over" then -- 1180
			placeBtn( -- 1182
				btn, -- 1182
				520, -- 1182
				550, -- 1182
				240, -- 1182
				56, -- 1182
				"again" -- 1182
			) -- 1182
			btn.text.text = "重　来" -- 1183
		else -- 1183
			hideBtn(btn) -- 1185
		end -- 1185
		if endOn then -- 1185
			local win = state == "win" -- 1189
			endTitleWin.visible = endOn and win -- 1190
			endTitleLose.visible = endOn and not win -- 1191
			endScore.text = tostring(math.floor(score + 0.5)) -- 1192
			endStat.text = ((((("填了 " .. tostring(filled)) .. " 个缺口 · 漏掉 ") .. tostring(timeouts)) .. " 次 · 转了 ") .. tostring(rotCount)) .. " 次" -- 1193
			endTip.text = win and "这一段墙补完了，城还在。" or "漏掉一个缺口，墙就漏了。" -- 1195
		end -- 1195
	end -- 1126
	local hover = false -- 1201
	local press = false -- 1201
	btnOff = 0 -- 1201
	local hoverX = -1 -- 1202
	local hoverY = -1 -- 1202
	local function inBtn(x, y) -- 1204
		if not btn.body.visible then -- 1204
			return false -- 1205
		end -- 1205
		return x >= btn.x and x <= btn.x + btn.w and y >= btn.y and y <= btn.y + btn.h -- 1206
	end -- 1204
	local function gapAt(px, py) -- 1209
		local best = nil -- 1210
		local bd = 1000000000 -- 1211
		for ____, g in ipairs(gaps) do -- 1212
			do -- 1212
				local gw = g.w * CELL -- 1213
				local gh = g.h * CELL -- 1213
				local r0 = WALL_T + g.r0 * CELL -- 1214
				local c = math.floor((px - g.x) / CELL) -- 1215
				local rr = math.floor((py - WALL_T) / CELL) -- 1216
				local inCell = false -- 1217
				for ____, cell in ipairs(g.cells) do -- 1218
					if cell[1] == c and cell[2] == rr then -- 1218
						inCell = true -- 1219
						break -- 1219
					end -- 1219
				end -- 1219
				local pad = 14 -- 1221
				local inBox = px >= g.x - pad and px <= g.x + gw + pad and py >= r0 - pad and py <= r0 + gh + pad -- 1222
				if not inCell and not inBox then -- 1222
					goto __continue258 -- 1224
				end -- 1224
				local cx = g.x + gw / 2 -- 1225
				local cy = r0 + gh / 2 -- 1225
				local d = (px - cx) * (px - cx) + (py - cy) * (py - cy) + (inCell and -1000000 or 0) -- 1226
				if d < bd then -- 1226
					bd = d -- 1227
					best = g -- 1227
				end -- 1227
			end -- 1227
			::__continue258:: -- 1227
		end -- 1227
		return best -- 1229
	end -- 1209
	local function rotateHeld() -- 1232
		if held == nil or rotLockT > 0 then -- 1232
			return -- 1233
		end -- 1233
		local vs = VARIANTS[held.shape] -- 1234
		if #vs <= 1 then -- 1234
			return -- 1235
		end -- 1235
		held.vi = (held.vi + 1) % #vs -- 1236
		rotLockT = ROT_LOCK -- 1237
		rotCount = rotCount + 1 -- 1238
		Audio:play("Audio/sfx1_turn.wav") -- 1239
	end -- 1232
	local function toggleHold(i, isRight) -- 1242
		if isRight then -- 1242
			held = hand[i + 1] -- 1244
			Audio:play("Audio/sfx1_place.wav") -- 1245
			local vs = VARIANTS[held.shape] -- 1246
			if #vs > 1 and rotLockT <= 0 then -- 1246
				held.vi = (held.vi + 1) % #vs -- 1248
				rotLockT = ROT_LOCK -- 1249
				rotCount = rotCount + 1 -- 1249
			end -- 1249
		else -- 1249
			local ____temp_6 -- 1252
			if held == hand[i + 1] then -- 1252
				____temp_6 = nil -- 1252
			else -- 1252
				____temp_6 = hand[i + 1] -- 1252
			end -- 1252
			held = ____temp_6 -- 1252
		end -- 1252
	end -- 1242
	local function tryPlace(px, py) -- 1256
		local g = gapAt(px, py) -- 1257
		if g == nil or held == nil then -- 1257
			return -- 1258
		end -- 1258
		local v = VARIANTS[held.shape][held.vi + 1] -- 1259
		if v.ck == g.ck then -- 1259
			local f = math.max( -- 1261
				0, -- 1261
				math.min(1, 1 - g.x / W) -- 1261
			) -- 1261
			local mult = 1 + 0.1 * math.min(filled, 10) -- 1262
			score = score + math.floor((20 + 180 * f) * mult * 10 + 0.5) / 10 -- 1263
			Audio:play("Audio/sfx1_fit.wav") -- 1264
			filled = filled + 1 -- 1265
			speedBase = math.min( -- 1266
				V_CAP, -- 1266
				V0 * 1.12 ^ math.floor(filled / 3) -- 1266
			) -- 1266
			flashGap = { -- 1267
				x = g.x, -- 1268
				y = WALL_T + g.r0 * CELL, -- 1268
				w = g.w * CELL, -- 1269
				h = g.h * CELL, -- 1269
				t = 0.32, -- 1269
				ok = true -- 1269
			} -- 1269
			local gain = math.floor((20 + 180 * f) * mult + 0.5) -- 1271
			if #pops < POP_POOL then -- 1271
				pops[#pops + 1] = { -- 1273
					x = g.x + g.w * CELL / 2, -- 1274
					y = WALL_T + g.r0 * CELL - 12, -- 1275
					v = gain, -- 1276
					t = 0.7, -- 1276
					dur = 0.7 -- 1276
				} -- 1276
			end -- 1276
			gaps = __TS__ArrayFilter( -- 1279
				gaps, -- 1279
				function(____, x) return x ~= g end -- 1279
			) -- 1279
			local i = __TS__ArrayIndexOf(hand, held) -- 1280
			if i >= 0 then -- 1280
				refillCard(i) -- 1281
			end -- 1281
			held = nil -- 1282
			spawnTimer = SPAWN_DELAY -- 1283
			setFace( -- 1284
				faceIdx("laugh"), -- 1284
				0.9 -- 1284
			) -- 1284
			if filled >= GAPS_TO_WIN then -- 1284
				state = "win" -- 1285
				Audio:play("Audio/sfx_win.wav") -- 1285
				stopLevelTrack() -- 1285
			end -- 1285
		else -- 1285
			Audio:play("Audio/sfx1_miss.wav") -- 1289
			shakeT = 0.28 -- 1290
			shakeTarget = g.id -- 1290
			flashGap = { -- 1291
				x = g.x, -- 1292
				y = WALL_T + g.r0 * CELL, -- 1292
				w = g.w * CELL, -- 1293
				h = g.h * CELL, -- 1293
				t = 0.28, -- 1293
				ok = false -- 1293
			} -- 1293
			held = nil -- 1295
			setFace( -- 1296
				faceIdx("dot"), -- 1296
				0.7 -- 1296
			) -- 1296
		end -- 1296
	end -- 1256
	local function handleTap(x, y, isRight) -- 1300
		if state ~= "play" then -- 1300
			return -- 1301
		end -- 1301
		if showSet then -- 1301
			local inPanel = x >= PX and x <= PX + PANEL_W and y >= PY and y <= PY + PANEL_H -- 1305
			if inPanel then -- 1305
				do -- 1305
					local i = 0 -- 1307
					while i < 2 do -- 1307
						if y >= barY[i + 1] - 12 and y <= barY[i + 1] + 18 then -- 1307
							local k = math.max( -- 1309
								0, -- 1309
								math.min(1, (x - IX) / IW) -- 1309
							) -- 1309
							if i == 0 then -- 1309
								audio.bgm = k -- 1310
							else -- 1310
								audio.sfx = k -- 1310
							end -- 1310
							return -- 1311
						end -- 1311
						i = i + 1 -- 1307
					end -- 1307
				end -- 1307
				if y >= PY + 152 and y <= PY + 190 then -- 1307
					showSet = false -- 1315
					if onExit ~= nil then -- 1315
						onExit() -- 1318
					else -- 1318
						reset() -- 1318
					end -- 1318
					return -- 1319
				end -- 1319
				return -- 1321
			end -- 1321
			showSet = false -- 1323
			return -- 1324
		end -- 1324
		if y >= SLOT_Y - 30 and y <= SLOT_Y + SLOT_H + 30 then -- 1324
			do -- 1324
				local i = 0 -- 1329
				while i < #hand do -- 1329
					local sx = HAND_X + i * (SLOT_W + SLOT_GAP) -- 1330
					if x >= sx and x <= sx + SLOT_W and y >= SLOT_Y - 20 and y <= SLOT_Y + SLOT_H + 20 then -- 1330
						toggleHold(i, isRight) -- 1332
						return -- 1333
					end -- 1333
					i = i + 1 -- 1329
				end -- 1329
			end -- 1329
			return -- 1336
		end -- 1336
		if y >= WALL_T - 40 and y <= WALL_B + 40 then -- 1336
			tryPlace(x, y) -- 1338
		end -- 1338
	end -- 1300
	layer.keyboardEnabled = true -- 1342
	layer:onKeyDown(function(key) -- 1343
		if key == "Space" then -- 1343
			if state == "ready" or state == "win" or state == "over" then -- 1343
				reset() -- 1345
			elseif state == "play" then -- 1345
				held = nil -- 1346
			end -- 1346
			return -- 1347
		end -- 1347
		if state ~= "play" or showSet then -- 1347
			return -- 1349
		end -- 1349
		if key == "R" then -- 1349
			rotateHeld() -- 1351
		elseif key == "Escape" then -- 1351
			held = nil -- 1353
		end -- 1353
	end) -- 1343
	layer.touchEnabled = true -- 1357
	layer:onTapBegan(function(t) -- 1359
		local x = t.location.x -- 1360
		local y = H - t.location.y -- 1361
		if inBtn(x, y) then -- 1361
			press = true -- 1362
		end -- 1362
	end) -- 1359
	layer:onMouseMove(function(t) -- 1366
		hoverX = t.location.x -- 1367
		hoverY = H - t.location.y -- 1368
		hover = inBtn(hoverX, hoverY) -- 1369
	end) -- 1366
	layer:onTapEnded(function(t) -- 1372
		local x = t.location.x -- 1373
		local y = H - t.location.y -- 1374
		if press and inBtn(x, y) then -- 1374
			press = false -- 1376
			if btn.kind == "start" or btn.kind == "again" then -- 1376
				reset() -- 1378
			elseif btn.kind == "next" then -- 1378
				onClear() -- 1380
			end -- 1380
			return -- 1382
		end -- 1382
		press = false -- 1384
		handleTap(x, y, false) -- 1385
	end) -- 1372
	local function update(dt) -- 1389
		if isPaused() then -- 1389
			return -- 1390
		end -- 1390
		timeAll = timeAll + dt -- 1391
		if faceHold > 0 then -- 1391
			faceHold = faceHold - dt -- 1393
			if faceHold <= 0 then -- 1393
				faceCur = 0 -- 1394
			end -- 1394
		end -- 1394
		if #pops > 0 then -- 1394
			do -- 1394
				local i = #pops - 1 -- 1399
				while i >= 0 do -- 1399
					local ____pops_index_7, ____t_8 = pops[i + 1], "t" -- 1399
					____pops_index_7[____t_8] = ____pops_index_7[____t_8] - dt -- 1400
					if pops[i + 1].t <= 0 then -- 1400
						__TS__ArraySplice(pops, i, 1) -- 1401
					end -- 1401
					i = i - 1 -- 1399
				end -- 1399
			end -- 1399
		end -- 1399
		if shakeT > 0 then -- 1399
			shakeT = math.max(0, shakeT - dt) -- 1404
		end -- 1404
		if flashGap ~= nil then -- 1404
			flashGap.t = flashGap.t - dt -- 1406
			if flashGap.t <= 0 then -- 1406
				flashGap = nil -- 1407
			end -- 1407
		end -- 1407
		if state == "play" then -- 1407
			if debugHold and held == nil and #gaps > 0 then -- 1407
				for ____, c in ipairs(hand) do -- 1413
					if VARIANTS[c.shape][c.vi + 1].ck == gaps[1].ck then -- 1413
						held = c -- 1414
						break -- 1414
					end -- 1414
				end -- 1414
			end -- 1414
			rotLockT = math.max(0, rotLockT - dt) -- 1417
			local v = speedBase -- 1418
			scrollX = scrollX + v * dt -- 1419
			for ____, g in ipairs(gaps) do -- 1420
				g.x = g.x + v * dt -- 1420
				g.age = g.age + dt -- 1420
			end -- 1420
			local dead = {} -- 1422
			for ____, g in ipairs(gaps) do -- 1423
				if g.x > W then -- 1423
					dead[#dead + 1] = g -- 1423
				end -- 1423
			end -- 1423
			if #dead > 0 then -- 1423
				for ____, g in ipairs(dead) do -- 1425
					gaps = __TS__ArrayFilter( -- 1425
						gaps, -- 1425
						function(____, x) return x ~= g end -- 1425
					) -- 1425
				end -- 1425
				timeouts = timeouts + #dead -- 1426
				setFace( -- 1427
					faceIdx("dot"), -- 1427
					1 -- 1427
				) -- 1427
				state = "over" -- 1428
				Audio:play("Audio/sfx_lose.wav") -- 1429
				stopLevelTrack() -- 1430
			end -- 1430
			if state == "play" and #gaps < MAX_GAPS then -- 1430
				spawnTimer = spawnTimer - dt -- 1434
				if spawnTimer <= 0 then -- 1434
					spawnTimer = spawnGap() and SPAWN_DELAY or 0.25 -- 1436
				end -- 1436
			end -- 1436
		end -- 1436
		syncWall() -- 1441
		syncGaps() -- 1442
		syncHand() -- 1443
		syncHud() -- 1444
		syncScreens() -- 1445
		syncSet() -- 1446
		syncPops() -- 1447
		syncBtn(btn, hover, press, dt) -- 1448
		syncReady(dt) -- 1449
		do -- 1449
			local i = 0 -- 1452
			while i < #faces do -- 1452
				faces[i + 1].opacity = i == faceCur and not (state == "win" or state == "over") and 1 or 0 -- 1453
				i = i + 1 -- 1452
			end -- 1452
		end -- 1452
	end -- 1389
	local function destroy() -- 1457
		layer:removeFromParent() -- 1457
	end -- 1457
	local cleared = false -- 1460
	local function skip() -- 1461
		if cleared then -- 1461
			return -- 1462
		end -- 1462
		cleared = true -- 1463
		onClear() -- 1464
	end -- 1461
	return { -- 1467
		update = function(dt) -- 1468
			update(dt) -- 1468
		end, -- 1468
		destroy = function() -- 1469
			destroy() -- 1469
		end, -- 1469
		isDone = function() return state == "win" or state == "over" end, -- 1470
		state = function() return state end, -- 1471
		skip = function() -- 1472
			skip() -- 1472
		end -- 1472
	} -- 1472
end -- 139
return ____exports -- 139