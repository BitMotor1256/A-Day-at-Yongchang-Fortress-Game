-- [ts]: Level4PreScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSubstr = ____lualib.__TS__StringSubstr -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local Color = ____Dora.Color -- 12
local Director = ____Dora.Director -- 12
local DrawNode = ____Dora.DrawNode -- 12
local Label = ____Dora.Label -- 12
local Size = ____Dora.Size -- 12
local Sprite = ____Dora.Sprite -- 12
local Vec2 = ____Dora.Vec2 -- 12
local ____SceneFrame = require("Script.SceneFrame") -- 13
local H = ____SceneFrame.H -- 13
local createSceneFrame = ____SceneFrame.createSceneFrame -- 13
local W = 1280 -- 15
local S = "Image/StartUI/" -- 16
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 17
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 18
local C_PAGE = Color(207, 196, 166, 255) -- 20
local C_CARD = Color(252, 247, 232, 255) -- 21
local C_INK = Color(36, 73, 70, 255) -- 22
local C_INK2 = Color(76, 99, 87, 255) -- 23
local C_VERM = Color(163, 59, 42, 255) -- 24
local C_TXT = Color(142, 46, 31, 255) -- 25
local C_MUTE = Color(126, 142, 128, 255) -- 26
local LINES = { -- 31
	{t = "城墙上凸出来这些，叫敌台。一共十二座。", mark = "turret", face = "wave"}, -- 32
	{t = "它们是空心的。人能进去，兵器也能存进去。凸出去，才看得见两边。", mark = "hollow", face = "dot"}, -- 33
	{t = "传消息全靠它们。白天烧烟，夜里举火，一座接一座。", mark = "smoke", face = "curvy"}, -- 34
	{t = "这规矩叫「接递通报」。我这儿冒烟，你看见，你再冒。", mark = "relay", face = "dot"}, -- 35
	{t = "烽数还分等级。一二百人点一烽，一万人点五烽，烧几股烟，就是来了多少人。", mark = "grade", face = "dot"}, -- 36
	{t = "敌人真到的那天，抢的就是这一串烟的时间。来试试。", mark = "", face = "wave"} -- 37
} -- 37
function ____exports.startLevel4Pre(onDone, startAt) -- 40
	Director.clearColor = C_PAGE -- 41
	local frame = createSceneFrame(0.18) -- 42
	local root = frame.inner -- 43
	local function block(p, x, y, w, h, c, a) -- 46
		local s = Sprite("Image/StartUI/white.png") -- 50
		s.size = Size(w, h) -- 51
		s.anchor = Vec2(0, 1) -- 52
		s.color = c -- 53
		s.opacity = a -- 54
		s.position = Vec2(x, H - y) -- 55
		s:addTo(p) -- 56
		return s -- 57
	end -- 46
	local function img(p, f, x, y, w, h) -- 59
		local s = Sprite(f) -- 60
		s.size = Size(w, h) -- 61
		s.anchor = Vec2(0, 1) -- 62
		s.position = Vec2(x, H - y) -- 63
		s:addTo(p) -- 64
		return s -- 65
	end -- 59
	local function toChars(str) -- 67
		local out = {} -- 68
		local i = 0 -- 69
		while i < #str do -- 69
			local c = __TS__StringCharCodeAt(str, i) -- 71
			local n = 1 -- 72
			if c >= 240 then -- 72
				n = 4 -- 73
			elseif c >= 224 then -- 73
				n = 3 -- 74
			elseif c >= 192 then -- 74
				n = 2 -- 75
			end -- 75
			out[#out + 1] = __TS__StringSubstr(str, i, n) -- 76
			i = i + n -- 77
		end -- 77
		return out -- 79
	end -- 67
	local function label(p, font, size, c, x, y, ax, ls) -- 81
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 85
		lb.color = c -- 86
		lb.anchor = Vec2(ax, 1) -- 87
		lb.scaleX = 0.5 -- 88
		lb.scaleY = 0.5 -- 89
		lb.position = Vec2(x, H - y + size) -- 90
		if ls > 0 then -- 90
			lb.spacing = math.floor(ls * 2 + 0.5) -- 91
		end -- 91
		lb:addTo(p) -- 92
		return lb -- 93
	end -- 81
	img( -- 97
		root, -- 97
		S .. "lv2_paper.png", -- 97
		0, -- 97
		0, -- 97
		W, -- 97
		H + 4 -- 97
	) -- 97
	block( -- 98
		root, -- 98
		56, -- 98
		44, -- 98
		W - 112, -- 98
		1.5, -- 98
		C_INK, -- 98
		0.55 -- 98
	) -- 98
	local hd = label( -- 99
		root, -- 99
		FONT_B, -- 99
		18, -- 99
		C_INK2, -- 99
		56, -- 99
		68, -- 99
		0, -- 99
		0.4 -- 99
	) -- 99
	hd.text = "四 · 敌台　关前" -- 100
	local SC_X = 120 -- 103
	local SC_Y = 104 -- 103
	local SC_W = 1040 -- 103
	local SC_H = 330 -- 103
	block( -- 104
		root, -- 104
		SC_X + 9, -- 104
		SC_Y + 9, -- 104
		SC_W, -- 104
		SC_H, -- 104
		C_INK, -- 104
		0.9 -- 104
	) -- 104
	img( -- 105
		root, -- 105
		S .. "lv4_scene.png", -- 105
		SC_X, -- 105
		SC_Y, -- 105
		SC_W, -- 105
		SC_H -- 105
	) -- 105
	block( -- 106
		root, -- 106
		SC_X, -- 106
		SC_Y, -- 106
		SC_W, -- 106
		3, -- 106
		C_INK, -- 106
		1 -- 106
	) -- 106
	block( -- 107
		root, -- 107
		SC_X, -- 107
		SC_Y + SC_H - 3, -- 107
		SC_W, -- 107
		3, -- 107
		C_INK, -- 107
		1 -- 107
	) -- 107
	block( -- 108
		root, -- 108
		SC_X, -- 108
		SC_Y, -- 108
		3, -- 108
		SC_H, -- 108
		C_INK, -- 108
		1 -- 108
	) -- 108
	block( -- 109
		root, -- 109
		SC_X + SC_W - 3, -- 109
		SC_Y, -- 109
		3, -- 109
		SC_H, -- 109
		C_INK, -- 109
		1 -- 109
	) -- 109
	block( -- 110
		root, -- 110
		SC_X - 3, -- 110
		SC_Y - 3, -- 110
		74, -- 110
		30, -- 110
		C_VERM, -- 110
		1 -- 110
	) -- 110
	label( -- 111
		root, -- 111
		FONT_B, -- 111
		17, -- 111
		C_CARD, -- 111
		SC_X + 14, -- 111
		SC_Y + 24, -- 111
		0, -- 111
		1.6 -- 111
	).text = "图一" -- 111
	local markKeys = { -- 114
		"turret", -- 114
		"hollow", -- 114
		"smoke", -- 114
		"relay", -- 114
		"grade" -- 114
	} -- 114
	local marks = { -- 115
		turret = {}, -- 115
		hollow = {}, -- 115
		smoke = {}, -- 115
		relay = {}, -- 115
		grade = {} -- 115
	} -- 115
	local function mk(k, n) -- 116
		local ____marks_k_0 = marks[k] -- 116
		____marks_k_0[#____marks_k_0 + 1] = n -- 116
	end -- 116
	local function mBlock(k, x, y, w, h, c, al) -- 118
		local sp = block( -- 119
			root, -- 119
			SC_X + x, -- 119
			SC_Y + y, -- 119
			w, -- 119
			h, -- 119
			c, -- 119
			al -- 119
		) -- 119
		mk(k, sp) -- 120
		return sp -- 121
	end -- 118
	local function mFrame(k, x, y, w, h, al) -- 123
		mBlock( -- 124
			k, -- 124
			x, -- 124
			y, -- 124
			w, -- 124
			3, -- 124
			C_VERM, -- 124
			al -- 124
		) -- 124
		mBlock( -- 125
			k, -- 125
			x, -- 125
			y + h - 3, -- 125
			w, -- 125
			3, -- 125
			C_VERM, -- 125
			al -- 125
		) -- 125
		mBlock( -- 126
			k, -- 126
			x, -- 126
			y, -- 126
			3, -- 126
			h, -- 126
			C_VERM, -- 126
			al -- 126
		) -- 126
		mBlock( -- 127
			k, -- 127
			x + w - 3, -- 127
			y, -- 127
			3, -- 127
			h, -- 127
			C_VERM, -- 127
			al -- 127
		) -- 127
	end -- 123
	local function mTip(k, x, y, str, sub) -- 129
		local mainW = #toChars(str) * 23 -- 130
		local subW = #sub > 0 and #toChars(sub) * 16 + 12 or 0 -- 131
		local w = 18 + mainW + subW + 18 -- 132
		mBlock( -- 133
			k, -- 133
			x - 4, -- 133
			y - 4, -- 133
			w + 8, -- 133
			50, -- 133
			C_INK, -- 133
			0.88 -- 133
		) -- 133
		mBlock( -- 134
			k, -- 134
			x, -- 134
			y, -- 134
			w, -- 134
			42, -- 134
			C_CARD, -- 134
			0.99 -- 134
		) -- 134
		mFrame( -- 135
			k, -- 135
			x, -- 135
			y, -- 135
			w, -- 135
			42, -- 135
			1 -- 135
		) -- 135
		local lb = label( -- 136
			root, -- 136
			FONT_B, -- 136
			22, -- 136
			C_TXT, -- 136
			SC_X + x + 16, -- 136
			SC_Y + y + 32, -- 136
			0, -- 136
			0.4 -- 136
		) -- 136
		lb.text = str -- 137
		mk(k, lb) -- 138
		if #sub > 0 then -- 138
			local sb = label( -- 140
				root, -- 140
				FONT_R, -- 140
				15, -- 140
				Color(76, 99, 87, 230), -- 140
				SC_X + x + 16 + mainW + 12, -- 140
				SC_Y + y + 31, -- 140
				0, -- 140
				0.2 -- 140
			) -- 140
			sb.text = sub -- 141
			mk(k, sb) -- 142
		end -- 142
	end -- 129
	mFrame( -- 147
		"turret", -- 147
		440, -- 147
		92, -- 147
		182, -- 147
		108, -- 147
		1 -- 147
	) -- 147
	mTip( -- 148
		"turret", -- 148
		196, -- 148
		92, -- 148
		"敌台", -- 148
		"凸出去，才看得见两边" -- 148
	) -- 148
	mFrame( -- 151
		"hollow", -- 151
		502, -- 151
		162, -- 151
		56, -- 151
		38, -- 151
		1 -- 151
	) -- 151
	mFrame( -- 152
		"hollow", -- 152
		466, -- 152
		104, -- 152
		128, -- 152
		44, -- 152
		1 -- 152
	) -- 152
	mTip( -- 153
		"hollow", -- 153
		214, -- 153
		192, -- 153
		"门里能进人", -- 153
		"上头那层存兵器" -- 153
	) -- 153
	mFrame( -- 156
		"smoke", -- 156
		486, -- 156
		8, -- 156
		106, -- 156
		96, -- 156
		1 -- 156
	) -- 156
	mTip( -- 157
		"smoke", -- 157
		604, -- 157
		26, -- 157
		"白天烧烟", -- 157
		"夜里举火" -- 157
	) -- 157
	local relayDn = DrawNode() -- 161
	relayDn:addTo(root) -- 162
	local function dashLine(x0, y0, x1, y1) -- 163
		local dx = x1 - x0 -- 164
		local dy = y1 - y0 -- 164
		local len = math.sqrt(dx * dx + dy * dy) -- 165
		local ux = dx / len -- 166
		local uy = dy / len -- 166
		local seg = 8 -- 167
		local gap = 6 -- 167
		do -- 167
			local d = 0 -- 168
			while d + seg < len do -- 168
				relayDn:drawSegment( -- 169
					Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)), -- 170
					Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))), -- 171
					1.2, -- 172
					Color(163, 59, 42, 235) -- 172
				) -- 172
				d = d + (seg + gap) -- 168
			end -- 168
		end -- 168
		local ax = x1 -- 176
		local ay = y1 -- 176
		for ____, s in ipairs({-1, 1}) do -- 177
			local ang = math.atan(uy, ux) + math.pi + s * 0.42 -- 178
			relayDn:drawSegment( -- 179
				Vec2(SC_X + ax, H - (SC_Y + ay)), -- 180
				Vec2( -- 181
					SC_X + ax + math.cos(ang) * 11, -- 181
					H - (SC_Y + ay + math.sin(ang) * 11) -- 181
				), -- 181
				1.2, -- 182
				Color(163, 59, 42, 235) -- 182
			) -- 182
		end -- 182
	end -- 163
	dashLine(206, 148, 452, 130) -- 186
	dashLine(608, 130, 838, 146) -- 187
	mk("relay", relayDn) -- 188
	mTip( -- 189
		"relay", -- 189
		322, -- 189
		242, -- 189
		"一座接一座", -- 189
		"我冒烟，你看见，你再冒" -- 189
	) -- 189
	local CX = 672 -- 192
	local CY = 22 -- 192
	local CW = 268 -- 192
	local CH = 140 -- 192
	mBlock( -- 193
		"grade", -- 193
		CX + 4, -- 193
		CY + 4, -- 193
		CW, -- 193
		CH, -- 193
		C_INK, -- 193
		0.28 -- 193
	) -- 193
	mBlock( -- 194
		"grade", -- 194
		CX, -- 194
		CY, -- 194
		CW, -- 194
		CH, -- 194
		C_CARD, -- 194
		0.98 -- 194
	) -- 194
	mFrame( -- 195
		"grade", -- 195
		CX, -- 195
		CY, -- 195
		CW, -- 195
		CH, -- 195
		1 -- 195
	) -- 195
	local gk = label( -- 196
		root, -- 196
		FONT_B, -- 196
		13, -- 196
		C_VERM, -- 196
		SC_X + CX + 14, -- 196
		SC_Y + CY + 24, -- 196
		0, -- 196
		2.8 -- 196
	) -- 196
	gk.text = "烽 数" -- 197
	mk("grade", gk) -- 198
	local rows = {{"一", "一二百人"}, {"三", "数千人"}, {"五", "上万人"}} -- 199
	do -- 199
		local i = 0 -- 200
		while i < 3 do -- 200
			local ry = CY + 36 + i * 24 -- 201
			local n = label( -- 202
				root, -- 202
				FONT_B, -- 202
				16, -- 202
				C_VERM, -- 202
				SC_X + CX + 16, -- 202
				SC_Y + ry + 16, -- 202
				0, -- 202
				0.4 -- 202
			) -- 202
			n.text = rows[i + 1][1] -- 203
			mk("grade", n) -- 204
			local u = label( -- 205
				root, -- 205
				FONT_R, -- 205
				15, -- 205
				C_INK, -- 205
				SC_X + CX + 42, -- 205
				SC_Y + ry + 16, -- 205
				0, -- 205
				0.4 -- 205
			) -- 205
			u.text = "烽" -- 206
			mk("grade", u) -- 207
			local v = label( -- 208
				root, -- 208
				FONT_R, -- 208
				15, -- 208
				C_INK, -- 208
				SC_X + CX + 72, -- 208
				SC_Y + ry + 16, -- 208
				0, -- 208
				0.2 -- 208
			) -- 208
			v.text = rows[i + 1][2] -- 209
			mk("grade", v) -- 210
			i = i + 1 -- 200
		end -- 200
	end -- 200
	mBlock( -- 212
		"grade", -- 212
		CX + 14, -- 212
		CY + 118, -- 212
		CW - 28, -- 212
		1, -- 212
		C_INK, -- 212
		0.16 -- 212
	) -- 212
	local fn = label( -- 213
		root, -- 213
		FONT_R, -- 213
		11.5, -- 213
		C_MUTE, -- 213
		SC_X + CX + 14, -- 213
		SC_Y + CY + 132, -- 213
		0, -- 213
		0.2 -- 213
	) -- 213
	fn.text = "烧几股烟，就是来了多少人" -- 214
	mk("grade", fn) -- 215
	local textA = 1 -- 219
	local fadeOut = 0 -- 220
	local nextIdx = -1 -- 221
	local curMark = "" -- 222
	local markA = {} -- 223
	for ____, k in ipairs(markKeys) do -- 225
		markA[k] = 0 -- 226
		for ____, sp in ipairs(marks[k]) do -- 227
			sp.visible = false -- 227
			sp.opacity = 0 -- 227
		end -- 227
	end -- 227
	local SAY_X = 120 -- 231
	local SAY_Y = 530 -- 231
	local SAY_W = 744 -- 231
	local SAY_H = 172 -- 231
	block( -- 232
		root, -- 232
		SAY_X + 7, -- 232
		SAY_Y + 7, -- 232
		SAY_W, -- 232
		SAY_H, -- 232
		C_INK, -- 232
		0.94 -- 232
	) -- 232
	block( -- 233
		root, -- 233
		SAY_X, -- 233
		SAY_Y, -- 233
		SAY_W, -- 233
		SAY_H, -- 233
		C_CARD, -- 233
		1 -- 233
	) -- 233
	block( -- 234
		root, -- 234
		SAY_X, -- 234
		SAY_Y, -- 234
		SAY_W, -- 234
		2.5, -- 234
		C_INK, -- 234
		1 -- 234
	) -- 234
	block( -- 235
		root, -- 235
		SAY_X, -- 235
		SAY_Y + SAY_H - 2.5, -- 235
		SAY_W, -- 235
		2.5, -- 235
		C_INK, -- 235
		1 -- 235
	) -- 235
	block( -- 236
		root, -- 236
		SAY_X, -- 236
		SAY_Y, -- 236
		2.5, -- 236
		SAY_H, -- 236
		C_INK, -- 236
		1 -- 236
	) -- 236
	block( -- 237
		root, -- 237
		SAY_X + SAY_W - 2.5, -- 237
		SAY_Y, -- 237
		2.5, -- 237
		SAY_H, -- 237
		C_INK, -- 237
		1 -- 237
	) -- 237
	block( -- 239
		root, -- 239
		136, -- 239
		509, -- 239
		96, -- 239
		34, -- 239
		C_VERM, -- 239
		1 -- 239
	) -- 239
	label( -- 240
		root, -- 240
		FONT_B, -- 240
		17, -- 240
		C_CARD, -- 240
		184, -- 240
		535, -- 240
		0.5, -- 240
		4.2 -- 240
	).text = "王 梓" -- 240
	local TX_SIZE = 32 -- 242
	local TX_STEP = TX_SIZE * 0.78 + 1 -- 242
	local TX_LINE = TX_SIZE + 14 -- 242
	local TX_COLS = math.floor((SAY_W - 68) / TX_STEP) -- 243
	local TX_N = TX_COLS * 3 -- 244
	local txChars = {} -- 245
	do -- 245
		local i = 0 -- 246
		while i < TX_N do -- 246
			local lb = label( -- 247
				root, -- 247
				FONT_R, -- 247
				TX_SIZE, -- 247
				C_INK, -- 247
				156, -- 247
				610, -- 247
				0, -- 247
				0.4 -- 247
			) -- 247
			lb.visible = false -- 248
			txChars[#txChars + 1] = lb -- 249
			i = i + 1 -- 246
		end -- 246
	end -- 246
	local seqLb = label( -- 251
		root, -- 251
		FONT_R, -- 251
		15, -- 251
		Color(76, 99, 87, 190), -- 251
		842, -- 251
		548, -- 251
		1, -- 251
		0 -- 251
	) -- 251
	local tipLb = label( -- 252
		root, -- 252
		FONT_R, -- 252
		16, -- 252
		Color(36, 73, 70, 175), -- 252
		842, -- 252
		690, -- 252
		1, -- 252
		0 -- 252
	) -- 252
	tipLb.text = "点击继续　P 跳过" -- 253
	local cap = label( -- 255
		root, -- 255
		FONT_R, -- 255
		16, -- 255
		Color(76, 99, 87, 210), -- 255
		756, -- 255
		462, -- 255
		1, -- 255
		0.6 -- 255
	) -- 255
	cap.text = "永昌堡 · 城墙与敌台（示意）" -- 256
	block( -- 258
		root, -- 258
		0, -- 258
		700, -- 258
		W, -- 258
		1.5, -- 258
		C_INK, -- 258
		0.5 -- 258
	) -- 258
	local foot = label( -- 259
		root, -- 259
		FONT_R, -- 259
		13, -- 259
		Color(36, 73, 70, 120), -- 259
		120, -- 259
		742, -- 259
		0, -- 259
		1.2 -- 259
	) -- 259
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 260
	local WZ_X = 1030 -- 263
	local WZ_Y = 404 -- 263
	local WZ_W = 250 -- 263
	local WZ_H = 344 -- 263
	local faces = {} -- 264
	for ____, n in ipairs({ -- 265
		"smile", -- 265
		"laugh", -- 265
		"dot", -- 265
		"wave", -- 265
		"curvy" -- 265
	}) do -- 265
		local sp = img( -- 266
			root, -- 266
			((S .. "face_") .. n) .. ".png", -- 266
			WZ_X, -- 266
			WZ_Y, -- 266
			WZ_W, -- 266
			WZ_H -- 266
		) -- 266
		sp.visible = false -- 267
		faces[n] = sp -- 268
	end -- 268
	local idx = -1 -- 272
	local typed = 0 -- 273
	local textLen = 0 -- 274
	local typing = false -- 275
	local done = false -- 276
	local state = 0 -- 277
	local time = 0 -- 278
	local born = 0 -- 279
	local function showLine(i) -- 281
		idx = i -- 282
		typed = 0 -- 283
		typing = true -- 284
		local L = LINES[i + 1] -- 285
		local chars = toChars(L.t) -- 286
		textLen = math.min(TX_N, #chars) -- 287
		do -- 287
			local n = 0 -- 288
			while n < TX_N do -- 288
				local lb = txChars[n + 1] -- 289
				if n < textLen then -- 289
					local col = n % TX_COLS -- 291
					local row = math.floor(n / TX_COLS) -- 292
					lb.text = chars[n + 1] -- 293
					lb.position = Vec2(156 + col * TX_STEP, H - (610 + row * TX_LINE) + TX_SIZE) -- 294
					lb.visible = false -- 295
				else -- 295
					lb.visible = false -- 297
				end -- 297
				n = n + 1 -- 288
			end -- 288
		end -- 288
		textA = 0 -- 300
		do -- 300
			local n = 0 -- 301
			while n < textLen do -- 301
				txChars[n + 1].opacity = 0 -- 301
				n = n + 1 -- 301
			end -- 301
		end -- 301
		local a = i + 1 -- 302
		seqLb.text = (((a < 10 and "0" or "") .. tostring(a)) .. " / ") .. tostring(#LINES) -- 303
		curMark = L.mark -- 304
		for k in pairs(faces) do -- 305
			faces[k].visible = k == L.face -- 305
		end -- 305
		tipLb.text = i == #LINES - 1 and "点击开始　P 跳过" or "点击继续　P 跳过" -- 306
	end -- 281
	local function finishTyping() -- 309
		typing = false -- 310
		typed = textLen -- 311
		do -- 311
			local n = 0 -- 312
			while n < textLen do -- 312
				txChars[n + 1].visible = true -- 312
				n = n + 1 -- 312
			end -- 312
		end -- 312
	end -- 309
	local function endAll() -- 315
		if state >= 2 then -- 315
			return -- 316
		end -- 316
		state = 2 -- 317
		frame:destroy() -- 318
		onDone() -- 319
	end -- 315
	local function tap() -- 322
		if state ~= 0 then -- 322
			return -- 323
		end -- 323
		if idx < 0 then -- 323
			showLine(0) -- 324
			return -- 324
		end -- 324
		if typing then -- 324
			finishTyping() -- 325
			return -- 325
		end -- 325
		if idx + 1 < #LINES then -- 325
			nextIdx = idx + 1 -- 326
			fadeOut = 0.14 -- 326
			return -- 326
		end -- 326
		if not done then -- 326
			done = true -- 327
			endAll() -- 327
		end -- 327
	end -- 322
	frame.input:onTapped(function() -- 330
		tap() -- 330
		return true -- 330
	end) -- 330
	showLine(startAt ~= nil and startAt or 0) -- 332
	state = 0 -- 333
	root:onKeyDown(function(key) -- 335
		if key == "P" then -- 335
			if born < 0.35 then -- 335
				return true -- 337
			end -- 337
			endAll() -- 338
			return true -- 339
		end -- 339
		if key == "Space" or key == "Return" then -- 339
			tap() -- 341
			return true -- 341
		end -- 341
		return false -- 342
	end) -- 335
	local function update(dt) -- 345
		time = time + dt -- 346
		born = born + dt -- 347
		local bob = math.sin(time * 1.5) * 2.4 -- 348
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 349
		for k in pairs(faces) do -- 350
			do -- 350
				local sp = faces[k] -- 351
				if not sp.visible then -- 351
					goto __continue58 -- 352
				end -- 352
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 353
			end -- 353
			::__continue58:: -- 353
		end -- 353
		for ____, k in ipairs(markKeys) do -- 356
			local target = k == curMark and 1 or 0 -- 357
			local step = dt / 0.38 -- 358
			if markA[k] < target then -- 358
				markA[k] = math.min(target, markA[k] + step) -- 359
			elseif markA[k] > target then -- 359
				markA[k] = math.max(target, markA[k] - step) -- 360
			end -- 360
			local a = markA[k] -- 361
			for ____, sp in ipairs(marks[k]) do -- 362
				sp.opacity = a -- 363
				sp.visible = a > 0.01 -- 364
			end -- 364
		end -- 364
		if fadeOut > 0 then -- 364
			fadeOut = fadeOut - dt -- 370
			textA = math.max(0, fadeOut / 0.14) -- 371
			do -- 371
				local n = 0 -- 372
				while n < textLen do -- 372
					txChars[n + 1].opacity = textA -- 372
					n = n + 1 -- 372
				end -- 372
			end -- 372
			if fadeOut <= 0 and nextIdx >= 0 then -- 372
				local n = nextIdx -- 374
				nextIdx = -1 -- 375
				showLine(n) -- 376
			end -- 376
			return -- 378
		end -- 378
		if textA < 1 then -- 378
			textA = math.min(1, textA + dt / 0.2) -- 382
			do -- 382
				local n = 0 -- 383
				while n < textLen do -- 383
					txChars[n + 1].opacity = textA -- 383
					n = n + 1 -- 383
				end -- 383
			end -- 383
		end -- 383
		if not typing or idx < 0 then -- 383
			return -- 386
		end -- 386
		typed = typed + dt * 31 -- 387
		if typed >= textLen then -- 387
			finishTyping() -- 388
			return -- 388
		end -- 388
		local n = math.floor(typed) -- 389
		do -- 389
			local k = 0 -- 390
			while k < n do -- 390
				txChars[k + 1].visible = true -- 390
				k = k + 1 -- 390
			end -- 390
		end -- 390
	end -- 345
	root:schedule(function(dt) -- 392
		update(dt) -- 392
		return false -- 392
	end) -- 392
	return { -- 394
		root = root, -- 395
		close = function() -- 396
			frame:destroy() -- 396
		end, -- 396
		isDone = function() return state == 2 end -- 397
	} -- 397
end -- 40
return ____exports -- 40