-- [ts]: Level3PreScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSubstr = ____lualib.__TS__StringSubstr -- 1
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 10
local bindSkipP = ____SkipKey.bindSkipP -- 10
local ____Dora = require("Dora") -- 11
local Color = ____Dora.Color -- 11
local Director = ____Dora.Director -- 11
local Label = ____Dora.Label -- 11
local Node = ____Dora.Node -- 11
local Size = ____Dora.Size -- 11
local Sprite = ____Dora.Sprite -- 11
local Vec2 = ____Dora.Vec2 -- 11
local ____SceneFrame = require("Script.SceneFrame") -- 12
local H = ____SceneFrame.H -- 12
local createSceneFrame = ____SceneFrame.createSceneFrame -- 12
local ____Bgm = require("Script.Bgm") -- 13
local playBgm = ____Bgm.playBgm -- 13
local W = 1280 -- 15
local S = "Image/StartUI/" -- 16
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 17
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 18
local C_PAGE = Color(207, 196, 166, 255) -- 20
local C_CARD = Color(252, 247, 232, 255) -- 21
local C_INK = Color(36, 73, 70, 255) -- 22
local C_INK2 = Color(76, 99, 87, 255) -- 23
local C_VERM = Color(163, 59, 42, 255) -- 24
local LINES = { -- 29
	{t = "这就是他们的田。堡里留了一百多亩。", mark = "field", face = "wave"}, -- 30
	{t = "水从城外河里来，过水门，进城里两条河，再流到田里。", mark = "flow", face = "curvy"}, -- 31
	{t = "门洞上头架着石桥，人从桥上过。闸板藏在桥底下。", mark = "bridge", face = "dot"}, -- 32
	{t = "闸一落，敌船进不来。可自家的水，也进不来了。", mark = "gate", face = "dot"}, -- 33
	{t = "平时闸开着。两条河的水进城，再分十条支渠，一块田一块田地淌过去。", mark = "eight", face = "curvy"}, -- 34
	{t = "这些田，一年能收两季。真围起来，全城就指着它。", mark = "field2", face = "dot"}, -- 35
	{t = "围城的时候，闸得一直关着。城里的水只出不进。", mark = "gate", face = "curvy"}, -- 36
	{t = "八块田都要灌，但怎么灌是个问题。", mark = "eight", face = "curvy"}, -- 37
	{t = "来体验一下节约用水的小游戏，控制水流，把每块田灌溉好。", mark = "", face = "wave"} -- 38
} -- 38
function ____exports.startLevel3Pre(onDone) -- 41
	local state -- 41
	playBgm("Audio/bgm_talk.wav") -- 42
	Director.clearColor = C_PAGE -- 43
	local frame = createSceneFrame(0.18) -- 47
	local root = frame.inner -- 48
	local function place(n, x, y) -- 51
		n.position = Vec2(x, H - y) -- 52
	end -- 51
	local function block(p, x, y, w, h, c, a) -- 54
		local s = Sprite("Image/StartUI/white.png") -- 58
		s.size = Size(w, h) -- 59
		s.anchor = Vec2(0, 1) -- 60
		s.color = c -- 61
		s.opacity = a -- 62
		place(s, x, y) -- 63
		s:addTo(p) -- 64
		return s -- 65
	end -- 54
	local function img(p, f, x, y, w, h) -- 67
		local s = Sprite(f) -- 68
		s.size = Size(w, h) -- 69
		s.anchor = Vec2(0, 1) -- 70
		place(s, x, y) -- 71
		s:addTo(p) -- 72
		return s -- 73
	end -- 67
	local function toChars(str) -- 78
		local out = {} -- 79
		local i = 0 -- 80
		while i < #str do -- 80
			local c = __TS__StringCharCodeAt(str, i) -- 82
			local n = 1 -- 83
			if c >= 240 then -- 83
				n = 4 -- 84
			elseif c >= 224 then -- 84
				n = 3 -- 85
			elseif c >= 192 then -- 85
				n = 2 -- 86
			end -- 86
			out[#out + 1] = __TS__StringSubstr(str, i, n) -- 87
			i = i + n -- 88
		end -- 88
		return out -- 90
	end -- 78
	local function label(p, font, size, c, x, y, ax, ls) -- 93
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 97
		lb.color = c -- 98
		lb.anchor = Vec2(ax, 1) -- 99
		lb.scaleX = 0.5 -- 100
		lb.scaleY = 0.5 -- 101
		lb.position = Vec2(x, H - y + size) -- 102
		if ls > 0 then -- 102
			lb.spacing = math.floor(ls * 2 + 0.5) -- 103
		end -- 103
		lb:addTo(p) -- 104
		return lb -- 105
	end -- 93
	img( -- 109
		root, -- 109
		S .. "lv3_post_scene.png", -- 109
		0, -- 109
		0, -- 109
		1, -- 109
		1 -- 109
	).visible = false -- 109
	img( -- 111
		root, -- 111
		S .. "lv2_paper.png", -- 111
		0, -- 111
		0, -- 111
		W, -- 111
		H + 4 -- 111
	) -- 111
	block( -- 113
		root, -- 113
		56, -- 113
		44, -- 113
		W - 112, -- 113
		1.5, -- 113
		C_INK, -- 113
		0.55 -- 113
	) -- 113
	local hd = label( -- 114
		root, -- 114
		FONT_B, -- 114
		18, -- 114
		C_INK2, -- 114
		56, -- 114
		68, -- 114
		0, -- 114
		0.4 -- 114
	) -- 114
	hd.text = "三 · 引流　关前" -- 115
	local SC_X = 120 -- 119
	local SC_Y = 104 -- 119
	local SC_W = 1040 -- 119
	local SC_H = 330 -- 119
	block( -- 120
		root, -- 120
		SC_X + 9, -- 120
		SC_Y + 9, -- 120
		SC_W, -- 120
		SC_H, -- 120
		C_INK, -- 120
		0.9 -- 120
	) -- 120
	img( -- 121
		root, -- 121
		S .. "lv3_post_scene.png", -- 121
		SC_X, -- 121
		SC_Y, -- 121
		SC_W, -- 121
		SC_H -- 121
	) -- 121
	block( -- 123
		root, -- 123
		SC_X, -- 123
		SC_Y, -- 123
		SC_W, -- 123
		3, -- 123
		C_INK, -- 123
		1 -- 123
	) -- 123
	block( -- 124
		root, -- 124
		SC_X, -- 124
		SC_Y + SC_H - 3, -- 124
		SC_W, -- 124
		3, -- 124
		C_INK, -- 124
		1 -- 124
	) -- 124
	block( -- 125
		root, -- 125
		SC_X, -- 125
		SC_Y, -- 125
		3, -- 125
		SC_H, -- 125
		C_INK, -- 125
		1 -- 125
	) -- 125
	block( -- 126
		root, -- 126
		SC_X + SC_W - 3, -- 126
		SC_Y, -- 126
		3, -- 126
		SC_H, -- 126
		C_INK, -- 126
		1 -- 126
	) -- 126
	block( -- 128
		root, -- 128
		SC_X - 3, -- 128
		SC_Y - 3, -- 128
		74, -- 128
		30, -- 128
		C_VERM, -- 128
		1 -- 128
	) -- 128
	local tag = label( -- 129
		root, -- 129
		FONT_B, -- 129
		17, -- 129
		C_CARD, -- 129
		SC_X + 14, -- 129
		SC_Y + 24, -- 129
		0, -- 129
		1.6 -- 129
	) -- 129
	tag.text = "图一" -- 130
	local marks = { -- 137
		field = {}, -- 137
		field2 = {}, -- 137
		flow = {}, -- 137
		bridge = {}, -- 137
		gate = {}, -- 137
		eight = {} -- 137
	} -- 137
	local markKeys = { -- 138
		"field", -- 138
		"field2", -- 138
		"flow", -- 138
		"bridge", -- 138
		"gate", -- 138
		"eight" -- 138
	} -- 138
	local function mkMark(k, n) -- 139
		local ____marks_k_0 = marks[k] -- 139
		____marks_k_0[#____marks_k_0 + 1] = n -- 139
	end -- 139
	local function mBlock(k, x, y, w, h, c, al) -- 142
		local sp = block( -- 143
			root, -- 143
			SC_X + x, -- 143
			SC_Y + y, -- 143
			w, -- 143
			h, -- 143
			c, -- 143
			al -- 143
		) -- 143
		mkMark(k, sp) -- 144
		return sp -- 145
	end -- 142
	local function mFrame(k, x, y, w, h, al) -- 147
		mBlock( -- 148
			k, -- 148
			x, -- 148
			y, -- 148
			w, -- 148
			3, -- 148
			C_VERM, -- 148
			al -- 148
		) -- 148
		mBlock( -- 149
			k, -- 149
			x, -- 149
			y + h - 3, -- 149
			w, -- 149
			3, -- 149
			C_VERM, -- 149
			al -- 149
		) -- 149
		mBlock( -- 150
			k, -- 150
			x, -- 150
			y, -- 150
			3, -- 150
			h, -- 150
			C_VERM, -- 150
			al -- 150
		) -- 150
		mBlock( -- 151
			k, -- 151
			x + w - 3, -- 151
			y, -- 151
			3, -- 151
			h, -- 151
			C_VERM, -- 151
			al -- 151
		) -- 151
	end -- 147
	local function mTip(k, x, y, str) -- 153
		local w = #toChars(str) * 24 + 34 -- 155
		mBlock( -- 156
			k, -- 156
			x - 4, -- 156
			y - 4, -- 156
			w + 8, -- 156
			48, -- 156
			C_INK, -- 156
			0.88 -- 156
		) -- 156
		mBlock( -- 157
			k, -- 157
			x, -- 157
			y, -- 157
			w, -- 157
			40, -- 157
			C_CARD, -- 157
			0.99 -- 157
		) -- 157
		mFrame( -- 158
			k, -- 158
			x, -- 158
			y, -- 158
			w, -- 158
			40, -- 158
			1 -- 158
		) -- 158
		local lb = label( -- 159
			root, -- 159
			FONT_B, -- 159
			22, -- 159
			Color(142, 46, 31, 255), -- 159
			SC_X + x + 18, -- 159
			SC_Y + y + 31, -- 159
			0, -- 159
			0.4 -- 159
		) -- 159
		lb.text = str -- 160
		mkMark(k, lb) -- 161
	end -- 153
	local function mNum(k, x, y, n) -- 165
		mBlock( -- 166
			k, -- 166
			x - 13, -- 166
			y - 13, -- 166
			26, -- 166
			26, -- 166
			C_VERM, -- 166
			1 -- 166
		) -- 166
		mBlock( -- 167
			k, -- 167
			x - 13, -- 167
			y - 13, -- 167
			26, -- 167
			2, -- 167
			C_INK, -- 167
			0.9 -- 167
		) -- 167
		local lb = label( -- 168
			root, -- 168
			FONT_B, -- 168
			15, -- 168
			C_CARD, -- 168
			SC_X + x, -- 168
			SC_Y + y + 7, -- 168
			0.5, -- 168
			0 -- 168
		) -- 168
		lb.text = tostring(n) -- 169
		mkMark(k, lb) -- 170
	end -- 165
	mFrame( -- 174
		"field", -- 174
		28, -- 174
		228, -- 174
		430, -- 174
		98, -- 174
		1 -- 174
	) -- 174
	mTip("field", 470, 250, "一百多亩") -- 175
	mFrame( -- 178
		"field2", -- 178
		28, -- 178
		228, -- 178
		430, -- 178
		98, -- 178
		1 -- 178
	) -- 178
	mTip("field2", 470, 250, "一年两收") -- 179
	do -- 179
		local i = 0 -- 183
		while i <= 12 do -- 183
			local t = i / 12 -- 184
			local mt = 1 - t -- 185
			local bx = mt * mt * 1014 + 2 * mt * t * 700 + t * t * 620 -- 186
			local by = mt * mt * 70 + 2 * mt * t * 94 + t * t * 146 -- 187
			mBlock( -- 188
				"flow", -- 188
				bx - 3, -- 188
				by - 3, -- 188
				6, -- 188
				6, -- 188
				C_VERM, -- 188
				0.85 -- 188
			) -- 188
			i = i + 1 -- 183
		end -- 183
	end -- 183
	mBlock( -- 190
		"flow", -- 190
		614, -- 190
		140, -- 190
		13, -- 190
		13, -- 190
		C_VERM, -- 190
		1 -- 190
	) -- 190
	mTip("flow", 52, 74, "水从城外河来") -- 191
	mFrame( -- 194
		"bridge", -- 194
		536, -- 194
		62, -- 194
		170, -- 194
		34, -- 194
		1 -- 194
	) -- 194
	mTip("bridge", 596, 172, "桥在上，闸在下") -- 195
	mFrame( -- 198
		"gate", -- 198
		566, -- 198
		80, -- 198
		108, -- 198
		46, -- 198
		1 -- 198
	) -- 198
	mTip("gate", 600, 128, "闸一落") -- 199
	mNum("eight", 300, 146, 1) -- 202
	mNum("eight", 736, 146, 2) -- 203
	mNum("eight", 250, 196, 3) -- 204
	mNum("eight", 786, 196, 4) -- 205
	mNum("eight", 186, 262, 5) -- 206
	mNum("eight", 850, 262, 6) -- 207
	mNum("eight", 126, 300, 7) -- 208
	mNum("eight", 910, 300, 8) -- 209
	mTip("eight", 404, 66, "八块田") -- 210
	for ____, k in ipairs(markKeys) do -- 213
		for ____, sp in ipairs(marks[k]) do -- 213
			sp.visible = false -- 213
		end -- 213
	end -- 213
	local SAY_X = 120 -- 216
	local SAY_Y = 530 -- 216
	local SAY_W = 744 -- 216
	local SAY_H = 172 -- 216
	block( -- 217
		root, -- 217
		SAY_X + 7, -- 217
		SAY_Y + 7, -- 217
		SAY_W, -- 217
		SAY_H, -- 217
		C_INK, -- 217
		0.94 -- 217
	) -- 217
	block( -- 218
		root, -- 218
		SAY_X, -- 218
		SAY_Y, -- 218
		SAY_W, -- 218
		SAY_H, -- 218
		C_CARD, -- 218
		1 -- 218
	) -- 218
	block( -- 220
		root, -- 220
		SAY_X, -- 220
		SAY_Y, -- 220
		SAY_W, -- 220
		2.5, -- 220
		C_INK, -- 220
		1 -- 220
	) -- 220
	block( -- 221
		root, -- 221
		SAY_X, -- 221
		SAY_Y + SAY_H - 2.5, -- 221
		SAY_W, -- 221
		2.5, -- 221
		C_INK, -- 221
		1 -- 221
	) -- 221
	block( -- 222
		root, -- 222
		SAY_X, -- 222
		SAY_Y, -- 222
		2.5, -- 222
		SAY_H, -- 222
		C_INK, -- 222
		1 -- 222
	) -- 222
	block( -- 223
		root, -- 223
		SAY_X + SAY_W - 2.5, -- 223
		SAY_Y, -- 223
		2.5, -- 223
		SAY_H, -- 223
		C_INK, -- 223
		1 -- 223
	) -- 223
	block( -- 226
		root, -- 226
		136, -- 226
		509, -- 226
		96, -- 226
		34, -- 226
		C_VERM, -- 226
		1 -- 226
	) -- 226
	local pill = label( -- 227
		root, -- 227
		FONT_B, -- 227
		15, -- 227
		C_CARD, -- 227
		184, -- 227
		534, -- 227
		0.5, -- 227
		4.2 -- 227
	) -- 227
	pill.text = "王 梓" -- 228
	local TX_N = 32 -- 233
	local TX_SIZE = 32 -- 234
	local txChars = {} -- 235
	do -- 235
		local i = 0 -- 236
		while i < TX_N do -- 236
			local lb = label( -- 237
				root, -- 237
				FONT_R, -- 237
				TX_SIZE, -- 237
				C_INK, -- 237
				156, -- 237
				610, -- 237
				0, -- 237
				0.4 -- 237
			) -- 237
			lb.visible = false -- 238
			txChars[#txChars + 1] = lb -- 239
			i = i + 1 -- 236
		end -- 236
	end -- 236
	local seqLb = label( -- 241
		root, -- 241
		FONT_R, -- 241
		15, -- 241
		Color(76, 99, 87, 190), -- 241
		842, -- 241
		548, -- 241
		1, -- 241
		0 -- 241
	) -- 241
	local tipLb = label( -- 242
		root, -- 242
		FONT_R, -- 242
		16, -- 242
		Color(36, 73, 70, 175), -- 242
		842, -- 242
		690, -- 242
		1, -- 242
		0 -- 242
	) -- 242
	tipLb.text = "点击继续　P 跳过" -- 243
	local cap = label( -- 246
		root, -- 246
		FONT_R, -- 246
		16, -- 246
		Color(76, 99, 87, 230), -- 246
		756, -- 246
		462, -- 246
		1, -- 246
		0.6 -- 246
	) -- 246
	cap.text = "永昌堡 · 堡内水田（示意）" -- 247
	block( -- 250
		root, -- 250
		0, -- 250
		700, -- 250
		W, -- 250
		1.5, -- 250
		C_INK, -- 250
		0.5 -- 250
	) -- 250
	local foot = label( -- 251
		root, -- 251
		FONT_R, -- 251
		13, -- 251
		Color(36, 73, 70, 120), -- 251
		120, -- 251
		742, -- 251
		0, -- 251
		1.2 -- 251
	) -- 251
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 252
	local WZ_X = 1030 -- 255
	local WZ_Y = 404 -- 255
	local WZ_W = 250 -- 255
	local WZ_H = 344 -- 255
	local faces = {} -- 256
	for ____, n in ipairs({ -- 257
		"smile", -- 257
		"laugh", -- 257
		"dot", -- 257
		"wave", -- 257
		"curvy" -- 257
	}) do -- 257
		local sp = img( -- 258
			root, -- 258
			((S .. "face_") .. n) .. ".png", -- 258
			WZ_X, -- 258
			WZ_Y, -- 258
			WZ_W, -- 258
			WZ_H -- 258
		) -- 258
		sp.visible = false -- 259
		faces[n] = sp -- 260
	end -- 260
	local idx = -1 -- 264
	local typed = 0 -- 265
	local textLen = 0 -- 266
	local typing = false -- 267
	local done = false -- 268
	local function showLine(i) -- 270
		idx = i -- 271
		typed = 0 -- 272
		typing = true -- 273
		local L = LINES[i + 1] -- 274
		local chars = toChars(L.t) -- 276
		local cx = 156 -- 277
		do -- 277
			local n = 0 -- 278
			while n < TX_N do -- 278
				local lb = txChars[n + 1] -- 279
				if n < #chars then -- 279
					lb.text = chars[n + 1] -- 281
					lb.position = Vec2(cx, H - 610 + TX_SIZE) -- 282
					cx = cx + (TX_SIZE * 0.78 + 1) -- 283
					lb.visible = false -- 284
				else -- 284
					lb.visible = false -- 286
				end -- 286
				n = n + 1 -- 278
			end -- 278
		end -- 278
		textLen = math.min(TX_N, #chars) -- 289
		seqLb.text = (((i + 1 < 10 and "0" or "") .. tostring(i + 1 < 10 and i + 1 or i + 1)) .. " / ") .. tostring(#LINES) -- 290
		for ____, k in ipairs(markKeys) do -- 292
			local on = k == L.mark -- 293
			for ____, sp in ipairs(marks[k]) do -- 294
				sp.visible = on -- 294
			end -- 294
		end -- 294
		for k in pairs(faces) do -- 297
			faces[k].visible = k == L.face -- 297
		end -- 297
		tipLb.text = i == #LINES - 1 and "点击收尾　P 跳过" or "点击继续　P 跳过" -- 298
	end -- 270
	local function finishTyping() -- 301
		typing = false -- 302
		typed = textLen -- 303
		do -- 303
			local n = 0 -- 304
			while n < textLen do -- 304
				txChars[n + 1].visible = true -- 304
				n = n + 1 -- 304
			end -- 304
		end -- 304
	end -- 301
	local function endAll() -- 307
		if state >= 2 then -- 307
			return -- 308
		end -- 308
		state = 2 -- 309
		frame:destroy() -- 310
		onDone() -- 311
	end -- 307
	local function tap() -- 314
		if state ~= 0 then -- 314
			return -- 315
		end -- 315
		if idx < 0 then -- 315
			showLine(0) -- 317
			return -- 317
		end -- 317
		if typing then -- 317
			finishTyping() -- 318
			return -- 318
		end -- 318
		if idx + 1 < #LINES then -- 318
			showLine(idx + 1) -- 319
			return -- 319
		end -- 319
		if not done then -- 319
			done = true -- 321
			endAll() -- 321
		end -- 321
	end -- 314
	state = 0 -- 324
	local born = 0 -- 325
	frame.input:onTapped(function() -- 328
		tap() -- 328
		return true -- 328
	end) -- 328
	local _START = 5 -- 332
	showLine(_START - 1) -- 333
	state = 0 -- 334
	bindSkipP( -- 340
		root, -- 340
		function() return born end, -- 340
		function() -- 340
			endAll() -- 340
		end -- 340
	) -- 340
	root:onKeyDown(function(key) -- 341
		if key == "Space" or key == "Return" then -- 341
			tap() -- 342
			return true -- 342
		end -- 342
		return false -- 343
	end) -- 341
	local acc = 0 -- 347
	local time = 0 -- 348
	local function update(dt) -- 349
		time = time + dt -- 350
		born = born + dt -- 351
		local bob = math.sin(time * 1.5) * 2.4 -- 353
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 355
		for k in pairs(faces) do -- 356
			do -- 356
				local sp = faces[k] -- 357
				if not sp.visible then -- 357
					goto __continue56 -- 358
				end -- 358
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 359
			end -- 359
			::__continue56:: -- 359
		end -- 359
		if not typing or idx < 0 then -- 359
			return -- 361
		end -- 361
		typed = typed + dt * 31 -- 362
		if typed >= textLen then -- 362
			finishTyping() -- 363
			return -- 363
		end -- 363
		local n = math.floor(typed) -- 364
		do -- 364
			local k = 0 -- 366
			while k < n do -- 366
				txChars[k + 1].visible = true -- 366
				k = k + 1 -- 366
			end -- 366
		end -- 366
		acc = acc + dt -- 367
	end -- 349
	root:schedule(function(dt) -- 369
		update(dt) -- 369
		return false -- 369
	end) -- 369
	return { -- 371
		root = root, -- 372
		close = function() -- 373
			frame:destroy() -- 373
		end, -- 373
		isDone = function() return state == 2 end -- 374
	} -- 374
end -- 41
function ____exports.showLevel3Placeholder(back, sub) -- 385
	if sub == nil then -- 385
		sub = "玩法开发中" -- 385
	end -- 385
	Director.clearColor = Color(23, 51, 48, 255) -- 386
	local r = Node() -- 389
	r.anchor = Vec2(0.5, 0.5) -- 390
	r.position = Vec2(0, 0) -- 391
	r:addTo(Director.ui) -- 392
	local function mk(size, color, text, y) -- 394
		local t = Label(("Font/SourceHanSerifSC-SemiBold.ttf;" .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 395
		t.text = text -- 396
		t.color = color -- 397
		t.anchor = Vec2(0.5, 0.5) -- 398
		t.position = Vec2(0, y) -- 399
		t:addTo(r) -- 400
	end -- 394
	mk( -- 402
		52, -- 402
		Color(233, 223, 196, 255), -- 402
		"三 · 引流", -- 402
		90 -- 402
	) -- 402
	mk( -- 403
		26, -- 403
		Color(163, 59, 42, 255), -- 403
		"玩法开发中", -- 403
		-10 -- 403
	) -- 403
	mk( -- 404
		20, -- 404
		Color(233, 223, 196, 150), -- 404
		"按 ESC 回主菜单", -- 404
		-110 -- 404
	) -- 404
	r:onKeyDown(function(key) -- 406
		if key == "Escape" then -- 406
			back() -- 407
			return true -- 407
		end -- 407
		return false -- 408
	end) -- 406
end -- 385
return ____exports -- 385