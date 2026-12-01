-- [ts]: Level4PreScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSubstr = ____lualib.__TS__StringSubstr -- 1
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 12
local bindSkipP = ____SkipKey.bindSkipP -- 12
local ____Dora = require("Dora") -- 13
local Color = ____Dora.Color -- 13
local Director = ____Dora.Director -- 13
local DrawNode = ____Dora.DrawNode -- 13
local Label = ____Dora.Label -- 13
local Size = ____Dora.Size -- 13
local Sprite = ____Dora.Sprite -- 13
local Vec2 = ____Dora.Vec2 -- 13
local ____SceneFrame = require("Script.SceneFrame") -- 14
local H = ____SceneFrame.H -- 14
local createSceneFrame = ____SceneFrame.createSceneFrame -- 14
local ____Bgm = require("Script.Bgm") -- 15
local playBgm = ____Bgm.playBgm -- 15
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
	{t = "城墙上凸出来这些，叫敌台。一共十二座。", mark = "turret", face = "wave"}, -- 34
	{t = "它们是空心的。人能进去，兵器也能存进去。凸出去，才看得见两边。", mark = "hollow", face = "dot"}, -- 35
	{t = "传消息全靠它们。白天烧烟，夜里举火，一座接一座。", mark = "smoke", face = "curvy"}, -- 36
	{t = "这规矩叫「接递通报」。我这儿冒烟，你看见，你再冒。", mark = "relay", face = "dot"}, -- 37
	{t = "烽数还分等级。一二百人点一烽，一万人点五烽，烧几股烟，就是来了多少人。", mark = "grade", face = "dot"}, -- 38
	{t = "敌人真到的那天，抢的就是这一串烟的时间。来体验一下吧。", mark = "", face = "wave"} -- 39
} -- 39
function ____exports.startLevel4Pre(onDone, startAt) -- 42
	playBgm("Audio/bgm_talk.wav") -- 43
	Director.clearColor = C_PAGE -- 44
	local frame = createSceneFrame(0.18) -- 45
	local root = frame.inner -- 46
	local function block(p, x, y, w, h, c, a) -- 49
		local s = Sprite("Image/StartUI/white.png") -- 53
		s.size = Size(w, h) -- 54
		s.anchor = Vec2(0, 1) -- 55
		s.color = c -- 56
		s.opacity = a -- 57
		s.position = Vec2(x, H - y) -- 58
		s:addTo(p) -- 59
		return s -- 60
	end -- 49
	local function img(p, f, x, y, w, h) -- 62
		local s = Sprite(f) -- 63
		s.size = Size(w, h) -- 64
		s.anchor = Vec2(0, 1) -- 65
		s.position = Vec2(x, H - y) -- 66
		s:addTo(p) -- 67
		return s -- 68
	end -- 62
	local function toChars(str) -- 70
		local out = {} -- 71
		local i = 0 -- 72
		while i < #str do -- 72
			local c = __TS__StringCharCodeAt(str, i) -- 74
			local n = 1 -- 75
			if c >= 240 then -- 75
				n = 4 -- 76
			elseif c >= 224 then -- 76
				n = 3 -- 77
			elseif c >= 192 then -- 77
				n = 2 -- 78
			end -- 78
			out[#out + 1] = __TS__StringSubstr(str, i, n) -- 79
			i = i + n -- 80
		end -- 80
		return out -- 82
	end -- 70
	local function label(p, font, size, c, x, y, ax, ls) -- 84
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 88
		lb.color = c -- 89
		lb.anchor = Vec2(ax, 1) -- 90
		lb.scaleX = 0.5 -- 91
		lb.scaleY = 0.5 -- 92
		lb.position = Vec2(x, H - y + size) -- 93
		if ls > 0 then -- 93
			lb.spacing = math.floor(ls * 2 + 0.5) -- 94
		end -- 94
		lb:addTo(p) -- 95
		return lb -- 96
	end -- 84
	img( -- 100
		root, -- 100
		S .. "lv2_paper.png", -- 100
		0, -- 100
		0, -- 100
		W, -- 100
		H + 4 -- 100
	) -- 100
	block( -- 101
		root, -- 101
		56, -- 101
		44, -- 101
		W - 112, -- 101
		1.5, -- 101
		C_INK, -- 101
		0.55 -- 101
	) -- 101
	local hd = label( -- 102
		root, -- 102
		FONT_B, -- 102
		18, -- 102
		C_INK2, -- 102
		56, -- 102
		68, -- 102
		0, -- 102
		0.4 -- 102
	) -- 102
	hd.text = "四 · 敌台　关前" -- 103
	local SC_X = 120 -- 106
	local SC_Y = 104 -- 106
	local SC_W = 1040 -- 106
	local SC_H = 330 -- 106
	block( -- 107
		root, -- 107
		SC_X + 9, -- 107
		SC_Y + 9, -- 107
		SC_W, -- 107
		SC_H, -- 107
		C_INK, -- 107
		0.9 -- 107
	) -- 107
	img( -- 108
		root, -- 108
		S .. "lv4_scene.png", -- 108
		SC_X, -- 108
		SC_Y, -- 108
		SC_W, -- 108
		SC_H -- 108
	) -- 108
	block( -- 109
		root, -- 109
		SC_X, -- 109
		SC_Y, -- 109
		SC_W, -- 109
		3, -- 109
		C_INK, -- 109
		1 -- 109
	) -- 109
	block( -- 110
		root, -- 110
		SC_X, -- 110
		SC_Y + SC_H - 3, -- 110
		SC_W, -- 110
		3, -- 110
		C_INK, -- 110
		1 -- 110
	) -- 110
	block( -- 111
		root, -- 111
		SC_X, -- 111
		SC_Y, -- 111
		3, -- 111
		SC_H, -- 111
		C_INK, -- 111
		1 -- 111
	) -- 111
	block( -- 112
		root, -- 112
		SC_X + SC_W - 3, -- 112
		SC_Y, -- 112
		3, -- 112
		SC_H, -- 112
		C_INK, -- 112
		1 -- 112
	) -- 112
	block( -- 113
		root, -- 113
		SC_X - 3, -- 113
		SC_Y - 3, -- 113
		74, -- 113
		30, -- 113
		C_VERM, -- 113
		1 -- 113
	) -- 113
	label( -- 114
		root, -- 114
		FONT_B, -- 114
		17, -- 114
		C_CARD, -- 114
		SC_X + 14, -- 114
		SC_Y + 24, -- 114
		0, -- 114
		1.6 -- 114
	).text = "图一" -- 114
	local markKeys = { -- 117
		"turret", -- 117
		"hollow", -- 117
		"smoke", -- 117
		"relay", -- 117
		"grade" -- 117
	} -- 117
	local marks = { -- 118
		turret = {}, -- 118
		hollow = {}, -- 118
		smoke = {}, -- 118
		relay = {}, -- 118
		grade = {} -- 118
	} -- 118
	local function mk(k, n) -- 119
		local ____marks_k_0 = marks[k] -- 119
		____marks_k_0[#____marks_k_0 + 1] = n -- 119
	end -- 119
	local function mBlock(k, x, y, w, h, c, al) -- 121
		local sp = block( -- 122
			root, -- 122
			SC_X + x, -- 122
			SC_Y + y, -- 122
			w, -- 122
			h, -- 122
			c, -- 122
			al -- 122
		) -- 122
		mk(k, sp) -- 123
		return sp -- 124
	end -- 121
	local function mFrame(k, x, y, w, h, al) -- 126
		mBlock( -- 127
			k, -- 127
			x, -- 127
			y, -- 127
			w, -- 127
			3, -- 127
			C_VERM, -- 127
			al -- 127
		) -- 127
		mBlock( -- 128
			k, -- 128
			x, -- 128
			y + h - 3, -- 128
			w, -- 128
			3, -- 128
			C_VERM, -- 128
			al -- 128
		) -- 128
		mBlock( -- 129
			k, -- 129
			x, -- 129
			y, -- 129
			3, -- 129
			h, -- 129
			C_VERM, -- 129
			al -- 129
		) -- 129
		mBlock( -- 130
			k, -- 130
			x + w - 3, -- 130
			y, -- 130
			3, -- 130
			h, -- 130
			C_VERM, -- 130
			al -- 130
		) -- 130
	end -- 126
	local function mTip(k, x, y, str, sub) -- 132
		local mainW = #toChars(str) * 23 -- 133
		local subW = #sub > 0 and #toChars(sub) * 16 + 12 or 0 -- 134
		local w = 18 + mainW + subW + 18 -- 135
		mBlock( -- 136
			k, -- 136
			x - 4, -- 136
			y - 4, -- 136
			w + 8, -- 136
			50, -- 136
			C_INK, -- 136
			0.88 -- 136
		) -- 136
		mBlock( -- 137
			k, -- 137
			x, -- 137
			y, -- 137
			w, -- 137
			42, -- 137
			C_CARD, -- 137
			0.99 -- 137
		) -- 137
		mFrame( -- 138
			k, -- 138
			x, -- 138
			y, -- 138
			w, -- 138
			42, -- 138
			1 -- 138
		) -- 138
		local lb = label( -- 139
			root, -- 139
			FONT_B, -- 139
			22, -- 139
			C_TXT, -- 139
			SC_X + x + 16, -- 139
			SC_Y + y + 32, -- 139
			0, -- 139
			0.4 -- 139
		) -- 139
		lb.text = str -- 140
		mk(k, lb) -- 141
		if #sub > 0 then -- 141
			local sb = label( -- 143
				root, -- 143
				FONT_R, -- 143
				15, -- 143
				Color(76, 99, 87, 230), -- 143
				SC_X + x + 16 + mainW + 12, -- 143
				SC_Y + y + 31, -- 143
				0, -- 143
				0.2 -- 143
			) -- 143
			sb.text = sub -- 144
			mk(k, sb) -- 145
		end -- 145
	end -- 132
	mFrame( -- 150
		"turret", -- 150
		440, -- 150
		92, -- 150
		182, -- 150
		108, -- 150
		1 -- 150
	) -- 150
	mTip( -- 151
		"turret", -- 151
		196, -- 151
		92, -- 151
		"敌台", -- 151
		"凸出去，才看得见两边" -- 151
	) -- 151
	mFrame( -- 154
		"hollow", -- 154
		502, -- 154
		162, -- 154
		56, -- 154
		38, -- 154
		1 -- 154
	) -- 154
	mFrame( -- 155
		"hollow", -- 155
		466, -- 155
		104, -- 155
		128, -- 155
		44, -- 155
		1 -- 155
	) -- 155
	mTip( -- 156
		"hollow", -- 156
		214, -- 156
		192, -- 156
		"门里能进人", -- 156
		"上头那层存兵器" -- 156
	) -- 156
	mFrame( -- 159
		"smoke", -- 159
		486, -- 159
		8, -- 159
		106, -- 159
		96, -- 159
		1 -- 159
	) -- 159
	mTip( -- 160
		"smoke", -- 160
		604, -- 160
		26, -- 160
		"白天烧烟", -- 160
		"夜里举火" -- 160
	) -- 160
	local relayDn = DrawNode() -- 164
	relayDn:addTo(root) -- 165
	local function dashLine(x0, y0, x1, y1) -- 166
		local dx = x1 - x0 -- 167
		local dy = y1 - y0 -- 167
		local len = math.sqrt(dx * dx + dy * dy) -- 168
		local ux = dx / len -- 169
		local uy = dy / len -- 169
		local seg = 8 -- 170
		local gap = 6 -- 170
		do -- 170
			local d = 0 -- 171
			while d + seg < len do -- 171
				relayDn:drawSegment( -- 172
					Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)), -- 173
					Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))), -- 174
					1.2, -- 175
					Color(163, 59, 42, 235) -- 175
				) -- 175
				d = d + (seg + gap) -- 171
			end -- 171
		end -- 171
		local ax = x1 -- 179
		local ay = y1 -- 179
		for ____, s in ipairs({-1, 1}) do -- 180
			local ang = math.atan(uy, ux) + math.pi + s * 0.42 -- 181
			relayDn:drawSegment( -- 182
				Vec2(SC_X + ax, H - (SC_Y + ay)), -- 183
				Vec2( -- 184
					SC_X + ax + math.cos(ang) * 11, -- 184
					H - (SC_Y + ay + math.sin(ang) * 11) -- 184
				), -- 184
				1.2, -- 185
				Color(163, 59, 42, 235) -- 185
			) -- 185
		end -- 185
	end -- 166
	dashLine(206, 148, 452, 130) -- 189
	dashLine(608, 130, 838, 146) -- 190
	mk("relay", relayDn) -- 191
	mTip( -- 192
		"relay", -- 192
		322, -- 192
		242, -- 192
		"一座接一座", -- 192
		"我冒烟，你看见，你再冒" -- 192
	) -- 192
	local CX = 672 -- 195
	local CY = 22 -- 195
	local CW = 268 -- 195
	local CH = 140 -- 195
	mBlock( -- 196
		"grade", -- 196
		CX + 4, -- 196
		CY + 4, -- 196
		CW, -- 196
		CH, -- 196
		C_INK, -- 196
		0.28 -- 196
	) -- 196
	mBlock( -- 197
		"grade", -- 197
		CX, -- 197
		CY, -- 197
		CW, -- 197
		CH, -- 197
		C_CARD, -- 197
		0.98 -- 197
	) -- 197
	mFrame( -- 198
		"grade", -- 198
		CX, -- 198
		CY, -- 198
		CW, -- 198
		CH, -- 198
		1 -- 198
	) -- 198
	local gk = label( -- 199
		root, -- 199
		FONT_B, -- 199
		13, -- 199
		C_VERM, -- 199
		SC_X + CX + 14, -- 199
		SC_Y + CY + 24, -- 199
		0, -- 199
		2.8 -- 199
	) -- 199
	gk.text = "烽 数" -- 200
	mk("grade", gk) -- 201
	local rows = {{"一", "一二百人"}, {"三", "数千人"}, {"五", "上万人"}} -- 202
	do -- 202
		local i = 0 -- 203
		while i < 3 do -- 203
			local ry = CY + 36 + i * 24 -- 204
			local n = label( -- 205
				root, -- 205
				FONT_B, -- 205
				16, -- 205
				C_VERM, -- 205
				SC_X + CX + 16, -- 205
				SC_Y + ry + 16, -- 205
				0, -- 205
				0.4 -- 205
			) -- 205
			n.text = rows[i + 1][1] -- 206
			mk("grade", n) -- 207
			local u = label( -- 208
				root, -- 208
				FONT_R, -- 208
				15, -- 208
				C_INK, -- 208
				SC_X + CX + 42, -- 208
				SC_Y + ry + 16, -- 208
				0, -- 208
				0.4 -- 208
			) -- 208
			u.text = "烽" -- 209
			mk("grade", u) -- 210
			local v = label( -- 211
				root, -- 211
				FONT_R, -- 211
				15, -- 211
				C_INK, -- 211
				SC_X + CX + 72, -- 211
				SC_Y + ry + 16, -- 211
				0, -- 211
				0.2 -- 211
			) -- 211
			v.text = rows[i + 1][2] -- 212
			mk("grade", v) -- 213
			i = i + 1 -- 203
		end -- 203
	end -- 203
	mBlock( -- 215
		"grade", -- 215
		CX + 14, -- 215
		CY + 118, -- 215
		CW - 28, -- 215
		1, -- 215
		C_INK, -- 215
		0.16 -- 215
	) -- 215
	local fn = label( -- 216
		root, -- 216
		FONT_R, -- 216
		11.5, -- 216
		C_MUTE, -- 216
		SC_X + CX + 14, -- 216
		SC_Y + CY + 132, -- 216
		0, -- 216
		0.2 -- 216
	) -- 216
	fn.text = "烧几股烟，就是来了多少人" -- 217
	mk("grade", fn) -- 218
	local textA = 1 -- 222
	local fadeOut = 0 -- 223
	local nextIdx = -1 -- 224
	local curMark = "" -- 225
	local markA = {} -- 226
	for ____, k in ipairs(markKeys) do -- 228
		markA[k] = 0 -- 229
		for ____, sp in ipairs(marks[k]) do -- 230
			sp.visible = false -- 230
			sp.opacity = 0 -- 230
		end -- 230
	end -- 230
	local SAY_X = 120 -- 234
	local SAY_Y = 530 -- 234
	local SAY_W = 744 -- 234
	local SAY_H = 172 -- 234
	block( -- 235
		root, -- 235
		SAY_X + 7, -- 235
		SAY_Y + 7, -- 235
		SAY_W, -- 235
		SAY_H, -- 235
		C_INK, -- 235
		0.94 -- 235
	) -- 235
	block( -- 236
		root, -- 236
		SAY_X, -- 236
		SAY_Y, -- 236
		SAY_W, -- 236
		SAY_H, -- 236
		C_CARD, -- 236
		1 -- 236
	) -- 236
	block( -- 237
		root, -- 237
		SAY_X, -- 237
		SAY_Y, -- 237
		SAY_W, -- 237
		2.5, -- 237
		C_INK, -- 237
		1 -- 237
	) -- 237
	block( -- 238
		root, -- 238
		SAY_X, -- 238
		SAY_Y + SAY_H - 2.5, -- 238
		SAY_W, -- 238
		2.5, -- 238
		C_INK, -- 238
		1 -- 238
	) -- 238
	block( -- 239
		root, -- 239
		SAY_X, -- 239
		SAY_Y, -- 239
		2.5, -- 239
		SAY_H, -- 239
		C_INK, -- 239
		1 -- 239
	) -- 239
	block( -- 240
		root, -- 240
		SAY_X + SAY_W - 2.5, -- 240
		SAY_Y, -- 240
		2.5, -- 240
		SAY_H, -- 240
		C_INK, -- 240
		1 -- 240
	) -- 240
	block( -- 242
		root, -- 242
		136, -- 242
		509, -- 242
		96, -- 242
		34, -- 242
		C_VERM, -- 242
		1 -- 242
	) -- 242
	label( -- 243
		root, -- 243
		FONT_B, -- 243
		17, -- 243
		C_CARD, -- 243
		184, -- 243
		535, -- 243
		0.5, -- 243
		4.2 -- 243
	).text = "王 梓" -- 243
	local TX_SIZE = 32 -- 245
	local TX_STEP = TX_SIZE * 0.78 + 1 -- 245
	local TX_LINE = TX_SIZE + 14 -- 245
	local TX_COLS = math.floor((SAY_W - 68) / TX_STEP) -- 246
	local TX_N = TX_COLS * 3 -- 247
	local txChars = {} -- 248
	do -- 248
		local i = 0 -- 249
		while i < TX_N do -- 249
			local lb = label( -- 250
				root, -- 250
				FONT_R, -- 250
				TX_SIZE, -- 250
				C_INK, -- 250
				156, -- 250
				610, -- 250
				0, -- 250
				0.4 -- 250
			) -- 250
			lb.visible = false -- 251
			txChars[#txChars + 1] = lb -- 252
			i = i + 1 -- 249
		end -- 249
	end -- 249
	local seqLb = label( -- 254
		root, -- 254
		FONT_R, -- 254
		15, -- 254
		Color(76, 99, 87, 190), -- 254
		842, -- 254
		548, -- 254
		1, -- 254
		0 -- 254
	) -- 254
	local tipLb = label( -- 255
		root, -- 255
		FONT_R, -- 255
		16, -- 255
		Color(36, 73, 70, 175), -- 255
		842, -- 255
		690, -- 255
		1, -- 255
		0 -- 255
	) -- 255
	tipLb.text = "点击继续　P 跳过" -- 256
	local cap = label( -- 258
		root, -- 258
		FONT_R, -- 258
		16, -- 258
		Color(76, 99, 87, 210), -- 258
		756, -- 258
		462, -- 258
		1, -- 258
		0.6 -- 258
	) -- 258
	cap.text = "永昌堡 · 城墙与敌台（示意）" -- 259
	block( -- 261
		root, -- 261
		0, -- 261
		700, -- 261
		W, -- 261
		1.5, -- 261
		C_INK, -- 261
		0.5 -- 261
	) -- 261
	local foot = label( -- 262
		root, -- 262
		FONT_R, -- 262
		13, -- 262
		Color(36, 73, 70, 120), -- 262
		120, -- 262
		742, -- 262
		0, -- 262
		1.2 -- 262
	) -- 262
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 263
	local WZ_X = 1030 -- 266
	local WZ_Y = 404 -- 266
	local WZ_W = 250 -- 266
	local WZ_H = 344 -- 266
	local faces = {} -- 267
	for ____, n in ipairs({ -- 268
		"smile", -- 268
		"laugh", -- 268
		"dot", -- 268
		"wave", -- 268
		"curvy" -- 268
	}) do -- 268
		local sp = img( -- 269
			root, -- 269
			((S .. "face_") .. n) .. ".png", -- 269
			WZ_X, -- 269
			WZ_Y, -- 269
			WZ_W, -- 269
			WZ_H -- 269
		) -- 269
		sp.visible = false -- 270
		faces[n] = sp -- 271
	end -- 271
	local idx = -1 -- 275
	local typed = 0 -- 276
	local textLen = 0 -- 277
	local typing = false -- 278
	local done = false -- 279
	local state = 0 -- 280
	local time = 0 -- 281
	local born = 0 -- 282
	local function showLine(i) -- 284
		idx = i -- 285
		typed = 0 -- 286
		typing = true -- 287
		local L = LINES[i + 1] -- 288
		local chars = toChars(L.t) -- 289
		textLen = math.min(TX_N, #chars) -- 290
		do -- 290
			local n = 0 -- 291
			while n < TX_N do -- 291
				local lb = txChars[n + 1] -- 292
				if n < textLen then -- 292
					local col = n % TX_COLS -- 294
					local row = math.floor(n / TX_COLS) -- 295
					lb.text = chars[n + 1] -- 296
					lb.position = Vec2(156 + col * TX_STEP, H - (610 + row * TX_LINE) + TX_SIZE) -- 297
					lb.visible = false -- 298
				else -- 298
					lb.visible = false -- 300
				end -- 300
				n = n + 1 -- 291
			end -- 291
		end -- 291
		textA = 0 -- 303
		do -- 303
			local n = 0 -- 304
			while n < textLen do -- 304
				txChars[n + 1].opacity = 0 -- 304
				n = n + 1 -- 304
			end -- 304
		end -- 304
		local a = i + 1 -- 305
		seqLb.text = (((a < 10 and "0" or "") .. tostring(a)) .. " / ") .. tostring(#LINES) -- 306
		curMark = L.mark -- 307
		for k in pairs(faces) do -- 308
			faces[k].visible = k == L.face -- 308
		end -- 308
		tipLb.text = i == #LINES - 1 and "点击开始　P 跳过" or "点击继续　P 跳过" -- 309
	end -- 284
	local function finishTyping() -- 312
		typing = false -- 313
		typed = textLen -- 314
		do -- 314
			local n = 0 -- 315
			while n < textLen do -- 315
				txChars[n + 1].visible = true -- 315
				n = n + 1 -- 315
			end -- 315
		end -- 315
	end -- 312
	local function endAll() -- 318
		if state >= 2 then -- 318
			return -- 319
		end -- 319
		state = 2 -- 320
		frame:destroy() -- 321
		onDone() -- 322
	end -- 318
	local function tap() -- 325
		if state ~= 0 then -- 325
			return -- 326
		end -- 326
		if idx < 0 then -- 326
			showLine(0) -- 327
			return -- 327
		end -- 327
		if typing then -- 327
			finishTyping() -- 328
			return -- 328
		end -- 328
		if idx + 1 < #LINES then -- 328
			nextIdx = idx + 1 -- 329
			fadeOut = 0.14 -- 329
			return -- 329
		end -- 329
		if not done then -- 329
			done = true -- 330
			endAll() -- 330
		end -- 330
	end -- 325
	frame.input:onTapped(function() -- 333
		tap() -- 333
		return true -- 333
	end) -- 333
	showLine(startAt ~= nil and startAt or 0) -- 335
	state = 0 -- 336
	bindSkipP( -- 338
		root, -- 338
		function() return born end, -- 338
		function() -- 338
			endAll() -- 338
		end -- 338
	) -- 338
	root:onKeyDown(function(key) -- 339
		if key == "Space" or key == "Return" then -- 339
			tap() -- 340
			return true -- 340
		end -- 340
		return false -- 341
	end) -- 339
	local function update(dt) -- 344
		time = time + dt -- 345
		born = born + dt -- 346
		local bob = math.sin(time * 1.5) * 2.4 -- 347
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 348
		for k in pairs(faces) do -- 349
			do -- 349
				local sp = faces[k] -- 350
				if not sp.visible then -- 350
					goto __continue58 -- 351
				end -- 351
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 352
			end -- 352
			::__continue58:: -- 352
		end -- 352
		for ____, k in ipairs(markKeys) do -- 355
			local target = k == curMark and 1 or 0 -- 356
			local step = dt / 0.38 -- 357
			if markA[k] < target then -- 357
				markA[k] = math.min(target, markA[k] + step) -- 358
			elseif markA[k] > target then -- 358
				markA[k] = math.max(target, markA[k] - step) -- 359
			end -- 359
			local a = markA[k] -- 360
			for ____, sp in ipairs(marks[k]) do -- 361
				sp.opacity = a -- 362
				sp.visible = a > 0.01 -- 363
			end -- 363
		end -- 363
		if fadeOut > 0 then -- 363
			fadeOut = fadeOut - dt -- 369
			textA = math.max(0, fadeOut / 0.14) -- 370
			do -- 370
				local n = 0 -- 371
				while n < textLen do -- 371
					txChars[n + 1].opacity = textA -- 371
					n = n + 1 -- 371
				end -- 371
			end -- 371
			if fadeOut <= 0 and nextIdx >= 0 then -- 371
				local n = nextIdx -- 373
				nextIdx = -1 -- 374
				showLine(n) -- 375
			end -- 375
			return -- 377
		end -- 377
		if textA < 1 then -- 377
			textA = math.min(1, textA + dt / 0.2) -- 381
			do -- 381
				local n = 0 -- 382
				while n < textLen do -- 382
					txChars[n + 1].opacity = textA -- 382
					n = n + 1 -- 382
				end -- 382
			end -- 382
		end -- 382
		if not typing or idx < 0 then -- 382
			return -- 385
		end -- 385
		typed = typed + dt * 31 -- 386
		if typed >= textLen then -- 386
			finishTyping() -- 387
			return -- 387
		end -- 387
		local n = math.floor(typed) -- 388
		do -- 388
			local k = 0 -- 389
			while k < n do -- 389
				txChars[k + 1].visible = true -- 389
				k = k + 1 -- 389
			end -- 389
		end -- 389
	end -- 344
	root:schedule(function(dt) -- 391
		update(dt) -- 391
		return false -- 391
	end) -- 391
	return { -- 393
		root = root, -- 394
		close = function() -- 395
			frame:destroy() -- 395
		end, -- 395
		isDone = function() return state == 2 end -- 396
	} -- 396
end -- 42
return ____exports -- 42