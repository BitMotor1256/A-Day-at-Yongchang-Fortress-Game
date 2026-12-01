-- [ts]: Level5End.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSubstr = ____lualib.__TS__StringSubstr -- 1
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 12
local bindSkipP = ____SkipKey.bindSkipP -- 12
local ____Bgm = require("Script.Bgm") -- 13
local playBgm = ____Bgm.playBgm -- 13
local ____Dora = require("Dora") -- 14
local Color = ____Dora.Color -- 14
local Director = ____Dora.Director -- 14
local DrawNode = ____Dora.DrawNode -- 14
local Label = ____Dora.Label -- 14
local Node = ____Dora.Node -- 14
local Size = ____Dora.Size -- 14
local Sprite = ____Dora.Sprite -- 14
local Vec2 = ____Dora.Vec2 -- 14
local ____SceneFrame = require("Script.SceneFrame") -- 15
local H = ____SceneFrame.H -- 15
local createSceneFrame = ____SceneFrame.createSceneFrame -- 15
local W = 1280 -- 17
local S = "Image/StartUI/" -- 18
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 19
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 20
local C_PAGE = Color(207, 196, 166, 255) -- 22
local C_CARD = Color(252, 247, 232, 255) -- 23
local C_INK = Color(36, 73, 70, 255) -- 24
local C_INK2 = Color(76, 99, 87, 255) -- 25
local C_VERM = Color(163, 59, 42, 255) -- 26
local C_TXT = Color(142, 46, 31, 255) -- 27
local C_MUTE = Color(126, 142, 128, 255) -- 28
local LINES = { -- 33
	{t = "永昌堡到这里就逛完了。希望你喜欢。", sc = 1, face = "wave"}, -- 34
	{t = "虽然在历史记录中，永昌堡成功防住了倭寇，但结局却是人走城空。", sc = 2, face = "dot"}, -- 35
	{t = "这也没办法。永昌堡被围困了那么久，又失去了和外界的联系，靠仅剩的田地根本不可能长久支撑下去。", sc = 3, face = "curvy"}, -- 36
	{t = "即便如此，倭寇终究拿永昌堡没办法。", sc = 4, face = "dot"}, -- 37
	{t = "永昌堡是靠着人民砌的墙，抵挡住倭寇的炮火。", sc = 5, face = "curvy"}, -- 38
	{t = "用「砻糠」的声响，让倭寇误判。", sc = 5, face = "curvy"}, -- 39
	{t = "靠着精湛的灌溉手艺，维持田地。", sc = 5, face = "curvy"}, -- 40
	{t = "同时也靠着「敌台」通风报信，让士兵做好战斗准备。", sc = 5, face = "dot"}, -- 41
	{t = "最后利用一手「瓮中捉鳖」，把敌人一波接着一波地击退。", sc = 5, face = "curvy"}, -- 42
	{t = "永昌堡守过 8 次城，没有一次败绩。现在你看见的堡，就是证明。", sc = 6, face = "dot"}, -- 43
	{t = "好了，永昌堡一日游就到这里。希望游玩的过程不会让你感到枯燥。拜拜啦。", sc = 7, face = "wave"} -- 44
} -- 44
function ____exports.startLevel5End(opts, startAt) -- 49
	local cardRoot, cardBg, BTN, btnNormal, btnHover, btnPress, hotTarget, pressA -- 49
	local onDone = opts.onNext -- 50
	Director.clearColor = C_PAGE -- 51
	local frame = createSceneFrame(0.18) -- 52
	local root = frame.inner -- 53
	local function block(p, x, y, w, h, c, a) -- 56
		local s = Sprite("Image/StartUI/white.png") -- 60
		s.size = Size(w, h) -- 61
		s.anchor = Vec2(0, 1) -- 62
		s.color = c -- 63
		s.opacity = a -- 64
		s.position = Vec2(x, H - y) -- 65
		s:addTo(p) -- 66
		return s -- 67
	end -- 56
	local function img(p, f, x, y, w, h) -- 69
		local s = Sprite(f) -- 70
		s.size = Size(w, h) -- 71
		s.anchor = Vec2(0, 1) -- 72
		s.position = Vec2(x, H - y) -- 73
		s:addTo(p) -- 74
		return s -- 75
	end -- 69
	local function toChars(str) -- 77
		local out = {} -- 78
		local i = 0 -- 79
		while i < #str do -- 79
			local c = __TS__StringCharCodeAt(str, i) -- 81
			local n = 1 -- 82
			if c >= 240 then -- 82
				n = 4 -- 83
			elseif c >= 224 then -- 83
				n = 3 -- 84
			elseif c >= 192 then -- 84
				n = 2 -- 85
			end -- 85
			out[#out + 1] = __TS__StringSubstr(str, i, n) -- 86
			i = i + n -- 87
		end -- 87
		return out -- 89
	end -- 77
	local function label(p, font, size, c, x, y, ax, ls) -- 91
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 95
		lb.color = c -- 96
		lb.anchor = Vec2(ax, 1) -- 97
		lb.scaleX = 0.5 -- 98
		lb.scaleY = 0.5 -- 99
		lb.position = Vec2(x, H - y + size) -- 100
		if ls > 0 then -- 100
			lb.spacing = math.floor(ls * 2 + 0.5) -- 101
		end -- 101
		lb:addTo(p) -- 102
		return lb -- 103
	end -- 91
	playBgm("Audio/bgm_talk.wav") -- 106
	img( -- 109
		root, -- 109
		S .. "lv2_paper.png", -- 109
		0, -- 109
		0, -- 109
		W, -- 109
		H + 4 -- 109
	) -- 109
	block( -- 110
		root, -- 110
		56, -- 110
		44, -- 110
		W - 112, -- 110
		1.5, -- 110
		C_INK, -- 110
		0.55 -- 110
	) -- 110
	local hd = label( -- 111
		root, -- 111
		FONT_B, -- 111
		18, -- 111
		C_INK2, -- 111
		56, -- 111
		68, -- 111
		0, -- 111
		0.4 -- 111
	) -- 111
	hd.text = "尾　声" -- 112
	local SC_X = 120 -- 115
	local SC_Y = 104 -- 115
	local SC_W = 1040 -- 115
	local SC_H = 330 -- 115
	block( -- 116
		root, -- 116
		SC_X + 9, -- 116
		SC_Y + 9, -- 116
		SC_W, -- 116
		SC_H, -- 116
		C_INK, -- 116
		0.9 -- 116
	) -- 116
	local scImg = {} -- 117
	do -- 117
		local i = 0 -- 118
		while i < 7 do -- 118
			local sp = img( -- 119
				root, -- 119
				((S .. "lv5end_sc") .. tostring(i + 1)) .. ".png", -- 119
				SC_X, -- 119
				SC_Y, -- 119
				SC_W, -- 119
				SC_H -- 119
			) -- 119
			sp.opacity = i == 0 and 1 or 0 -- 120
			scImg[#scImg + 1] = sp -- 121
			i = i + 1 -- 118
		end -- 118
	end -- 118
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
	block( -- 127
		root, -- 127
		SC_X - 3, -- 127
		SC_Y - 3, -- 127
		74, -- 127
		30, -- 127
		C_VERM, -- 127
		1 -- 127
	) -- 127
	label( -- 128
		root, -- 128
		FONT_B, -- 128
		17, -- 128
		C_CARD, -- 128
		SC_X + 14, -- 128
		SC_Y + 24, -- 128
		0, -- 128
		1.6 -- 128
	).text = "图一" -- 128
	local markKeys = {"yard", "opengate", "three", "archers"} -- 131
	local marks = {yard = {}, opengate = {}, three = {}, archers = {}} -- 132
	local function mk(k, n) -- 133
		local ____marks_k_0 = marks[k] -- 133
		____marks_k_0[#____marks_k_0 + 1] = n -- 133
	end -- 133
	local function mBlock(k, x, y, w, h, c, al) -- 135
		local sp = block( -- 136
			root, -- 136
			SC_X + x, -- 136
			SC_Y + y, -- 136
			w, -- 136
			h, -- 136
			c, -- 136
			al -- 136
		) -- 136
		mk(k, sp) -- 137
		return sp -- 138
	end -- 135
	local function mFrame(k, x, y, w, h, al) -- 140
		mBlock( -- 141
			k, -- 141
			x, -- 141
			y, -- 141
			w, -- 141
			3, -- 141
			C_VERM, -- 141
			al -- 141
		) -- 141
		mBlock( -- 142
			k, -- 142
			x, -- 142
			y + h - 3, -- 142
			w, -- 142
			3, -- 142
			C_VERM, -- 142
			al -- 142
		) -- 142
		mBlock( -- 143
			k, -- 143
			x, -- 143
			y, -- 143
			3, -- 143
			h, -- 143
			C_VERM, -- 143
			al -- 143
		) -- 143
		mBlock( -- 144
			k, -- 144
			x + w - 3, -- 144
			y, -- 144
			3, -- 144
			h, -- 144
			C_VERM, -- 144
			al -- 144
		) -- 144
	end -- 140
	local function mTip(k, x, y, str, sub) -- 146
		local mainW = #toChars(str) * 23 -- 147
		local subW = #sub > 0 and #toChars(sub) * 16 + 12 or 0 -- 148
		local w = 18 + mainW + subW + 18 -- 149
		mBlock( -- 150
			k, -- 150
			x - 4, -- 150
			y - 4, -- 150
			w + 8, -- 150
			50, -- 150
			C_INK, -- 150
			0.88 -- 150
		) -- 150
		mBlock( -- 151
			k, -- 151
			x, -- 151
			y, -- 151
			w, -- 151
			42, -- 151
			C_CARD, -- 151
			0.99 -- 151
		) -- 151
		mFrame( -- 152
			k, -- 152
			x, -- 152
			y, -- 152
			w, -- 152
			42, -- 152
			1 -- 152
		) -- 152
		local lb = label( -- 153
			root, -- 153
			FONT_B, -- 153
			22, -- 153
			C_TXT, -- 153
			SC_X + x + 16, -- 153
			SC_Y + y + 32, -- 153
			0, -- 153
			0.4 -- 153
		) -- 153
		lb.text = str -- 154
		mk(k, lb) -- 155
		if #sub > 0 then -- 155
			local sb = label( -- 157
				root, -- 157
				FONT_R, -- 157
				15, -- 157
				Color(76, 99, 87, 230), -- 157
				SC_X + x + 16 + mainW + 12, -- 157
				SC_Y + y + 31, -- 157
				0, -- 157
				0.2 -- 157
			) -- 157
			sb.text = sub -- 158
			mk(k, sb) -- 159
		end -- 159
	end -- 146
	mFrame( -- 164
		"yard", -- 164
		424, -- 164
		158, -- 164
		192, -- 164
		152, -- 164
		1 -- 164
	) -- 164
	mTip( -- 165
		"yard", -- 165
		640, -- 165
		196, -- 165
		"瓮城", -- 165
		"主城门外围出来的小院" -- 165
	) -- 165
	mFrame( -- 168
		"opengate", -- 168
		490, -- 168
		262, -- 168
		60, -- 168
		44, -- 168
		1 -- 168
	) -- 168
	local opDn = DrawNode() -- 169
	opDn:addTo(root) -- 170
	local function dashLine(x0, y0, x1, y1) -- 171
		local dx = x1 - x0 -- 172
		local dy = y1 - y0 -- 172
		local len = math.sqrt(dx * dx + dy * dy) -- 173
		local ux = dx / len -- 174
		local uy = dy / len -- 174
		local seg = 8 -- 175
		local gap = 6 -- 175
		do -- 175
			local d = 0 -- 176
			while d + seg < len do -- 176
				opDn:drawSegment( -- 177
					Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)), -- 178
					Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))), -- 179
					1.2, -- 180
					Color(163, 59, 42, 235) -- 180
				) -- 180
				d = d + (seg + gap) -- 176
			end -- 176
		end -- 176
		local ang = math.atan(uy, ux) + math.pi -- 183
		for ____, sg in ipairs({-1, 1}) do -- 184
			local a2 = ang + sg * 0.42 -- 185
			opDn:drawSegment( -- 186
				Vec2(SC_X + x1, H - (SC_Y + y1)), -- 187
				Vec2( -- 188
					SC_X + x1 + math.cos(a2) * 11, -- 188
					H - (SC_Y + y1 + math.sin(a2) * 11) -- 188
				), -- 188
				1.2, -- 189
				Color(163, 59, 42, 235) -- 189
			) -- 189
		end -- 189
	end -- 171
	dashLine(492, 278, 372, 292) -- 193
	mk("opengate", opDn) -- 194
	mTip( -- 195
		"opengate", -- 195
		300, -- 195
		262, -- 195
		"外门不关死", -- 195
		"放他们进来" -- 195
	) -- 195
	mFrame( -- 198
		"three", -- 198
		424, -- 198
		158, -- 198
		26, -- 198
		152, -- 198
		1 -- 198
	) -- 198
	mFrame( -- 199
		"three", -- 199
		590, -- 199
		158, -- 199
		26, -- 199
		152, -- 199
		1 -- 199
	) -- 199
	mFrame( -- 200
		"three", -- 200
		424, -- 200
		276, -- 200
		192, -- 200
		30, -- 200
		1 -- 200
	) -- 200
	mFrame( -- 201
		"three", -- 201
		494, -- 201
		110, -- 201
		52, -- 201
		60, -- 201
		1 -- 201
	) -- 201
	mTip( -- 202
		"three", -- 202
		646, -- 202
		112, -- 202
		"三面是墙", -- 202
		"主城门还关着" -- 202
	) -- 202
	local arDn = DrawNode() -- 205
	arDn:addTo(root) -- 206
	local function arrowTo(x0, y0, x1, y1) -- 207
		local dx = x1 - x0 -- 208
		local dy = y1 - y0 -- 208
		local len = math.sqrt(dx * dx + dy * dy) -- 209
		local ux = dx / len -- 210
		local uy = dy / len -- 210
		local seg = 9 -- 211
		local gap = 6 -- 211
		do -- 211
			local d = 0 -- 212
			while d + seg < len do -- 212
				arDn:drawSegment( -- 213
					Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)), -- 214
					Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))), -- 215
					1.2, -- 216
					Color(163, 59, 42, 235) -- 216
				) -- 216
				d = d + (seg + gap) -- 212
			end -- 212
		end -- 212
		local ang = math.atan(uy, ux) + math.pi -- 219
		for ____, sg in ipairs({-1, 1}) do -- 220
			local a2 = ang + sg * 0.42 -- 221
			arDn:drawSegment( -- 222
				Vec2(SC_X + x1, H - (SC_Y + y1)), -- 223
				Vec2( -- 224
					SC_X + x1 + math.cos(a2) * 11, -- 224
					H - (SC_Y + y1 + math.sin(a2) * 11) -- 224
				), -- 224
				1.2, -- 225
				Color(163, 59, 42, 235) -- 225
			) -- 225
		end -- 225
	end -- 207
	arrowTo(440, 190, 512, 226) -- 229
	arrowTo(600, 214, 528, 228) -- 230
	arrowTo(520, 288, 520, 236) -- 231
	mk("archers", arDn) -- 232
	mTip( -- 233
		"archers", -- 233
		126, -- 233
		228, -- 233
		"箭从三面下来", -- 233
		"退不出去" -- 233
	) -- 233
	local textA = 1 -- 237
	local fadeOut = 0 -- 238
	local nextIdx = -1 -- 239
	local curMark = "" -- 240
	local markA = {} -- 241
	for ____, k in ipairs(markKeys) do -- 243
		markA[k] = 0 -- 244
		for ____, sp in ipairs(marks[k]) do -- 245
			sp.visible = false -- 245
			sp.opacity = 0 -- 245
		end -- 245
	end -- 245
	local SAY_X = 120 -- 249
	local SAY_Y = 530 -- 249
	local SAY_W = 744 -- 249
	local SAY_H = 172 -- 249
	block( -- 250
		root, -- 250
		SAY_X + 7, -- 250
		SAY_Y + 7, -- 250
		SAY_W, -- 250
		SAY_H, -- 250
		C_INK, -- 250
		0.94 -- 250
	) -- 250
	block( -- 251
		root, -- 251
		SAY_X, -- 251
		SAY_Y, -- 251
		SAY_W, -- 251
		SAY_H, -- 251
		C_CARD, -- 251
		1 -- 251
	) -- 251
	block( -- 252
		root, -- 252
		SAY_X, -- 252
		SAY_Y, -- 252
		SAY_W, -- 252
		2.5, -- 252
		C_INK, -- 252
		1 -- 252
	) -- 252
	block( -- 253
		root, -- 253
		SAY_X, -- 253
		SAY_Y + SAY_H - 2.5, -- 253
		SAY_W, -- 253
		2.5, -- 253
		C_INK, -- 253
		1 -- 253
	) -- 253
	block( -- 254
		root, -- 254
		SAY_X, -- 254
		SAY_Y, -- 254
		2.5, -- 254
		SAY_H, -- 254
		C_INK, -- 254
		1 -- 254
	) -- 254
	block( -- 255
		root, -- 255
		SAY_X + SAY_W - 2.5, -- 255
		SAY_Y, -- 255
		2.5, -- 255
		SAY_H, -- 255
		C_INK, -- 255
		1 -- 255
	) -- 255
	block( -- 257
		root, -- 257
		136, -- 257
		509, -- 257
		96, -- 257
		34, -- 257
		C_VERM, -- 257
		1 -- 257
	) -- 257
	label( -- 258
		root, -- 258
		FONT_B, -- 258
		17, -- 258
		C_CARD, -- 258
		184, -- 258
		535, -- 258
		0.5, -- 258
		4.2 -- 258
	).text = "王 梓" -- 258
	local TX_SIZE = 32 -- 260
	local TX_STEP = TX_SIZE * 0.78 + 1 -- 260
	local TX_LINE = TX_SIZE + 14 -- 260
	local TX_COLS = math.floor((SAY_W - 68) / TX_STEP) -- 261
	local TX_N = TX_COLS * 3 -- 262
	local txChars = {} -- 263
	do -- 263
		local i = 0 -- 264
		while i < TX_N do -- 264
			local lb = label( -- 265
				root, -- 265
				FONT_R, -- 265
				TX_SIZE, -- 265
				C_INK, -- 265
				156, -- 265
				610, -- 265
				0, -- 265
				0.4 -- 265
			) -- 265
			lb.visible = false -- 266
			txChars[#txChars + 1] = lb -- 267
			i = i + 1 -- 264
		end -- 264
	end -- 264
	local seqLb = label( -- 269
		root, -- 269
		FONT_R, -- 269
		15, -- 269
		Color(76, 99, 87, 190), -- 269
		842, -- 269
		548, -- 269
		1, -- 269
		0 -- 269
	) -- 269
	local tipLb = label( -- 270
		root, -- 270
		FONT_R, -- 270
		16, -- 270
		Color(36, 73, 70, 175), -- 270
		842, -- 270
		690, -- 270
		1, -- 270
		0 -- 270
	) -- 270
	tipLb.text = "点击继续　P 跳过" -- 271
	local cap = label( -- 273
		root, -- 273
		FONT_R, -- 273
		16, -- 273
		Color(76, 99, 87, 210), -- 273
		756, -- 273
		462, -- 273
		1, -- 273
		0.6 -- 273
	) -- 273
	cap.text = "永昌堡 · 嘉靖三十八年建成（全景示意）" -- 274
	block( -- 276
		root, -- 276
		0, -- 276
		700, -- 276
		W, -- 276
		1.5, -- 276
		C_INK, -- 276
		0.5 -- 276
	) -- 276
	local foot = label( -- 277
		root, -- 277
		FONT_R, -- 277
		13, -- 277
		Color(36, 73, 70, 120), -- 277
		120, -- 277
		742, -- 277
		0, -- 277
		1.2 -- 277
	) -- 277
	foot.text = "永昌堡 · 嘉靖四十年 · 五月" -- 278
	local WZ_X = 1030 -- 281
	local WZ_Y = 404 -- 281
	local WZ_W = 250 -- 281
	local WZ_H = 344 -- 281
	local faces = {} -- 282
	for ____, n in ipairs({ -- 283
		"smile", -- 283
		"laugh", -- 283
		"dot", -- 283
		"wave", -- 283
		"curvy" -- 283
	}) do -- 283
		local sp = img( -- 284
			root, -- 284
			((S .. "face_") .. n) .. ".png", -- 284
			WZ_X, -- 284
			WZ_Y, -- 284
			WZ_W, -- 284
			WZ_H -- 284
		) -- 284
		sp.visible = false -- 285
		faces[n] = sp -- 286
	end -- 286
	local idx = -1 -- 290
	local typed = 0 -- 291
	local textLen = 0 -- 292
	local typing = false -- 293
	local done = false -- 294
	local state = 0 -- 295
	local time = 0 -- 296
	local born = 0 -- 297
	local function showLine(i) -- 299
		idx = i -- 300
		typed = 0 -- 301
		typing = true -- 302
		local L = LINES[i + 1] -- 303
		local chars = toChars(L.t) -- 304
		textLen = math.min(TX_N, #chars) -- 305
		do -- 305
			local n = 0 -- 306
			while n < TX_N do -- 306
				local lb = txChars[n + 1] -- 307
				if n < textLen then -- 307
					local col = n % TX_COLS -- 309
					local row = math.floor(n / TX_COLS) -- 310
					lb.text = chars[n + 1] -- 311
					lb.position = Vec2(156 + col * TX_STEP, H - (610 + row * TX_LINE) + TX_SIZE) -- 312
					lb.visible = false -- 313
				else -- 313
					lb.visible = false -- 315
				end -- 315
				n = n + 1 -- 306
			end -- 306
		end -- 306
		do -- 306
			local z = 0 -- 318
			while z < 7 do -- 318
				scImg[z + 1].opacity = z + 1 == L.sc and 1 or 0 -- 318
				z = z + 1 -- 318
			end -- 318
		end -- 318
		textA = 0 -- 319
		do -- 319
			local n = 0 -- 320
			while n < textLen do -- 320
				txChars[n + 1].opacity = 0 -- 320
				n = n + 1 -- 320
			end -- 320
		end -- 320
		local a = i + 1 -- 321
		seqLb.text = (((a < 10 and "0" or "") .. tostring(a)) .. " / ") .. tostring(#LINES) -- 322
		curMark = "" -- 323
		for k in pairs(faces) do -- 324
			faces[k].visible = k == L.face -- 324
		end -- 324
		tipLb.text = i == #LINES - 1 and "点击结束　P 跳过" or "点击继续　P 跳过" -- 325
	end -- 299
	local function finishTyping() -- 328
		typing = false -- 329
		typed = textLen -- 330
		do -- 330
			local n = 0 -- 331
			while n < textLen do -- 331
				txChars[n + 1].visible = true -- 331
				n = n + 1 -- 331
			end -- 331
		end -- 331
	end -- 328
	local cardT = -1 -- 335
	local function showCard() -- 336
		state = 1 -- 337
		cardT = 0 -- 338
		cardRoot.visible = true -- 339
		for ____, n in ipairs(txChars) do -- 340
			n.opacity = 0 -- 340
		end -- 340
		seqLb.opacity = 0 -- 341
		tipLb.opacity = 0 -- 341
	end -- 336
	local function endAll() -- 344
		if state >= 2 then -- 344
			return -- 345
		end -- 345
		state = 2 -- 346
		frame:destroy() -- 347
		onDone() -- 348
	end -- 344
	local function tap() -- 351
		if state == 1 then -- 351
			if cardT > 1.9 then -- 351
				endAll() -- 353
			end -- 353
			return -- 354
		end -- 354
		if state ~= 0 then -- 354
			return -- 356
		end -- 356
		if idx < 0 then -- 356
			showLine(0) -- 357
			return -- 357
		end -- 357
		if typing then -- 357
			finishTyping() -- 358
			return -- 358
		end -- 358
		if idx + 1 < #LINES then -- 358
			nextIdx = idx + 1 -- 359
			fadeOut = 0.14 -- 359
			return -- 359
		end -- 359
		if not done then -- 359
			done = true -- 361
			showCard() -- 361
		end -- 361
	end -- 351
	frame.input:onTapped(function() -- 364
		tap() -- 364
		return true -- 364
	end) -- 364
	showLine(startAt ~= nil and startAt or 0) -- 366
	state = 0 -- 367
	bindSkipP( -- 369
		root, -- 369
		function() return born end, -- 369
		function() -- 369
			endAll() -- 369
		end -- 369
	) -- 369
	root:onKeyDown(function(key) -- 370
		if key == "Space" or key == "Return" then -- 370
			tap() -- 371
			return true -- 371
		end -- 371
		return false -- 372
	end) -- 370
	local function update(dt) -- 375
		if cardT >= 0 then -- 375
			cardT = cardT + dt -- 378
			local v = cardT / 0.72 -- 379
			local t2 = v < 0 and 0 or (v > 1 and 1 or v) -- 380
			local a = t2 * t2 * (3 - 2 * t2) -- 381
			cardBg.opacity = a -- 382
			cardBg.position = Vec2(0, H + (1 - a) * 14) -- 383
			local aBtn2 = cardT > 1.3 and math.min(1, (cardT - 1.3) / 0.42) or 0 -- 385
			local isPress = pressA > 0.5 -- 386
			local isHot = hotTarget > 0.5 -- 387
			btnNormal.opacity = (isPress or isHot) and 0 or aBtn2 -- 388
			btnHover.opacity = isHot and not isPress and aBtn2 or 0 -- 389
			btnPress.opacity = isPress and aBtn2 or 0 -- 390
			local dy = isPress and 2 or 0 -- 391
			btnNormal.position = Vec2(BTN.x, H - BTN.y + dy) -- 392
			btnHover.position = Vec2(BTN.x, H - BTN.y + dy) -- 393
			btnPress.position = Vec2(BTN.x, H - BTN.y + dy) -- 394
		end -- 394
		time = time + dt -- 397
		born = born + dt -- 398
		local bob = math.sin(time * 1.5) * 2.4 -- 399
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 400
		for k in pairs(faces) do -- 401
			do -- 401
				local sp = faces[k] -- 402
				if not sp.visible then -- 402
					goto __continue71 -- 403
				end -- 403
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 404
			end -- 404
			::__continue71:: -- 404
		end -- 404
		for ____, k in ipairs(markKeys) do -- 407
			local target = 0 -- 408
			local step = dt / 0.38 -- 409
			if markA[k] < target then -- 409
				markA[k] = math.min(target, markA[k] + step) -- 410
			elseif markA[k] > target then -- 410
				markA[k] = math.max(target, markA[k] - step) -- 411
			end -- 411
			local a = markA[k] -- 412
			for ____, sp in ipairs(marks[k]) do -- 413
				sp.opacity = a -- 414
				sp.visible = a > 0.01 -- 415
			end -- 415
		end -- 415
		if fadeOut > 0 then -- 415
			fadeOut = fadeOut - dt -- 421
			textA = math.max(0, fadeOut / 0.14) -- 422
			do -- 422
				local n = 0 -- 423
				while n < textLen do -- 423
					txChars[n + 1].opacity = textA -- 423
					n = n + 1 -- 423
				end -- 423
			end -- 423
			if fadeOut <= 0 and nextIdx >= 0 then -- 423
				local n = nextIdx -- 425
				nextIdx = -1 -- 426
				showLine(n) -- 427
			end -- 427
			return -- 429
		end -- 429
		if textA < 1 then -- 429
			textA = math.min(1, textA + dt / 0.2) -- 433
			do -- 433
				local n = 0 -- 434
				while n < textLen do -- 434
					txChars[n + 1].opacity = textA -- 434
					n = n + 1 -- 434
				end -- 434
			end -- 434
		end -- 434
		if not typing or idx < 0 then -- 434
			return -- 437
		end -- 437
		typed = typed + dt * 31 -- 438
		if typed >= textLen then -- 438
			finishTyping() -- 439
			return -- 439
		end -- 439
		local n = math.floor(typed) -- 440
		do -- 440
			local k = 0 -- 441
			while k < n do -- 441
				txChars[k + 1].visible = true -- 441
				k = k + 1 -- 441
			end -- 441
		end -- 441
	end -- 375
	root:schedule(function(dt) -- 443
		update(dt) -- 443
		return false -- 443
	end) -- 443
	cardRoot = Node() -- 445
	cardRoot:addTo(root) -- 446
	cardRoot.visible = false -- 447
	cardBg = img( -- 448
		cardRoot, -- 448
		S .. "lv5end_cardfull.png", -- 448
		0, -- 448
		0, -- 448
		W, -- 448
		H -- 448
	) -- 448
	cardBg.opacity = 0 -- 449
	BTN = {x = 581, y = 486, w = 118, h = 56} -- 451
	btnNormal = img( -- 452
		cardRoot, -- 452
		S .. "lv5btn_normal.png", -- 452
		BTN.x, -- 452
		BTN.y, -- 452
		120, -- 452
		62 -- 452
	) -- 452
	btnHover = img( -- 453
		cardRoot, -- 453
		S .. "lv5btn_hover.png", -- 453
		BTN.x, -- 453
		BTN.y, -- 453
		120, -- 453
		62 -- 453
	) -- 453
	btnPress = img( -- 454
		cardRoot, -- 454
		S .. "lv5btn_press.png", -- 454
		BTN.x, -- 454
		BTN.y, -- 454
		120, -- 454
		62 -- 454
	) -- 454
	btnHover.opacity = 0 -- 455
	btnPress.opacity = 0 -- 455
	hotTarget = 0 -- 456
	pressA = 0 -- 456
	local function inBtn(px, py) -- 457
		return px > BTN.x - 4 and px < BTN.x + BTN.w + 4 and py > BTN.y - 4 and py < BTN.y + BTN.h + 4 -- 458
	end -- 457
	frame.input:onMouseMove(function(t) -- 463
		local py = H - t.location.y -- 464
		hotTarget = cardT > 1.3 and inBtn(t.location.x, py) and 1 or 0 -- 465
	end) -- 463
	frame.input:onTapBegan(function(t) -- 467
		local py = H - t.location.y -- 468
		if cardT > 1.3 and inBtn(t.location.x, py) then -- 468
			pressA = 1 -- 469
		end -- 469
	end) -- 467
	frame.input:onTapEnded(function() -- 471
		pressA = 0 -- 471
	end) -- 471
	return { -- 473
		root = root, -- 474
		close = function() -- 475
			frame:destroy() -- 475
		end, -- 475
		isDone = function() return state == 2 end -- 476
	} -- 476
end -- 49
return ____exports -- 49