-- [ts]: Level4PostScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Spread = ____lualib.__TS__Spread -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 6
local Color = ____Dora.Color -- 6
local DrawNode = ____Dora.DrawNode -- 6
local Label = ____Dora.Label -- 6
local Node = ____Dora.Node -- 6
local Rect = ____Dora.Rect -- 6
local Size = ____Dora.Size -- 6
local Sprite = ____Dora.Sprite -- 6
local Vec2 = ____Dora.Vec2 -- 6
local ____SceneFrame = require("Script.SceneFrame") -- 7
local H = ____SceneFrame.H -- 7
local createSceneFrame = ____SceneFrame.createSceneFrame -- 7
local nvg = require("nvg") -- 12
local W = 1280 -- 14
local S = "Image/StartUI/" -- 15
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 16
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 17
local C_PAPER = Color(233, 223, 196, 255) -- 20
local C_CARD = Color(252, 247, 232, 255) -- 21
local C_INK = Color(36, 73, 70, 255) -- 22
local C_INK2 = Color(76, 99, 87, 255) -- 23
local C_MUTE = Color(126, 142, 128, 255) -- 24
local C_VERM = Color(163, 59, 42, 255) -- 25
local SC = {x = 120, y = 104, w = 1040, h = 330} -- 28
local SAY = {x = 120, y = 530, w = 744, h = 172} -- 29
local HDR_LINE_Y = 44 -- 30
local function clamp(v, a, b) -- 32
	return v < a and a or (v > b and b or v) -- 32
end -- 32
local function rgb(c, a) -- 33
	return Color( -- 33
		c.r, -- 33
		c.g, -- 33
		c.b, -- 33
		math.floor(clamp(a, 0, 1) * 255 + 0.5) -- 33
	) -- 33
end -- 33
local function mixC(a, b, t) -- 34
	return Color(a.r + (b.r - a.r) * t, a.g + (b.g - a.g) * t, a.b + (b.b - a.b) * t, 255) -- 35
end -- 34
local function Y(v) -- 36
	return H - v -- 36
end -- 36
local LINES = { -- 40
	{t = "跑得挺快啊你。十二个，一个没落下。", fx = "all", face = "laugh"}, -- 41
	{t = "我爷说他小时候碰上一回。就这个架势，满墙都是火。城底下看的人，腿肚子直转筋。", fx = "count", face = "curvy"}, -- 42
	{t = "其实那火不是给城里看的。给对面那座看的——它瞅见这边冒烟，才跟着冒。", fx = "chain", face = "dot"}, -- 43
	{t = "所以断一座就完了。后面那座等着看呢，看不见，它就不冒——一串全停了。", fx = "chain", face = "dot"}, -- 44
	{t = "这城是嘉靖三十七年修的，修了三年呢。修好以后，倭寇真来过，但没进来。", fx = "dawn", face = "wave"}, -- 45
	{t = "烟传得再快，也快不过两条腿。等它传到城里，咱俩早进去了。接下来，我们去看看瓮城。", fx = "dawn", face = "smile"} -- 46
} -- 46
local XS = { -- 50
	140, -- 50
	232, -- 50
	324, -- 50
	420, -- 50
	520, -- 50
	620, -- 50
	716, -- 50
	808, -- 50
	900 -- 50
} -- 50
local NEAR = { -- 51
	false, -- 51
	false, -- 51
	false, -- 51
	true, -- 51
	true, -- 51
	true, -- 51
	false, -- 51
	false, -- 51
	false -- 51
} -- 51
function ____exports.startLevel4Post(opts) -- 56
	local tagImgs, tagSize, fxKey, FXS -- 56
	local frame = createSceneFrame(0.18) -- 57
	local root = frame.inner -- 58
	local bg = Sprite(S .. "white.png") -- 61
	bg.size = Size(W, H + 4) -- 62
	bg.anchor = Vec2(0, 1) -- 63
	bg.color = C_PAPER -- 64
	bg.position = Vec2(0, H) -- 65
	bg:addTo(root) -- 66
	local stage = Node() -- 69
	stage.size = Size(W, H) -- 70
	stage.anchor = Vec2(0, 0) -- 71
	stage.position = Vec2(0, 0) -- 72
	stage:addTo(root) -- 73
	local lineIdx = 0 -- 75
	stage:onRender(function() -- 76
		nvg.ApplyTransform(stage) -- 77
		nvg.BeginPath() -- 79
		nvg.Rect( -- 80
			SC.x, -- 80
			Y(SC.y + SC.h), -- 80
			SC.w, -- 80
			SC.h -- 80
		) -- 80
		nvg.FillColor(Color(42, 63, 60, 255)) -- 81
		nvg.Fill() -- 82
		nvg.BeginPath() -- 85
		nvg.Rect( -- 86
			SC.x, -- 86
			Y(SC.y + SC.h), -- 86
			SC.w, -- 86
			SC.h -- 86
		) -- 86
		nvg.FillPaint(nvg.LinearGradient( -- 87
			0, -- 87
			Y(SC.y), -- 87
			0, -- 87
			Y(SC.y + SC.h), -- 87
			Color(38, 56, 58, 255), -- 88
			Color(74, 91, 80, 255) -- 88
		)) -- 88
		nvg.Fill() -- 89
		local stars = { -- 92
			{88, 42}, -- 92
			{174, 26}, -- 92
			{266, 52}, -- 92
			{352, 30}, -- 92
			{470, 20}, -- 92
			{596, 38}, -- 92
			{702, 22}, -- 92
			{820, 46}, -- 92
			{934, 28} -- 92
		} -- 92
		do -- 92
			local i = 0 -- 93
			while i < #stars do -- 93
				local p = stars[i + 1] -- 94
				nvg.BeginPath() -- 95
				nvg.Circle(SC.x + p[1] * 0 + (p[1] or 0), 0, 0) -- 96
				nvg.Circle( -- 97
					p[1], -- 97
					Y(SC.y + p[2]), -- 97
					i % 3 == 0 and 1.6 or 1.1 -- 97
				) -- 97
				nvg.FillColor(Color( -- 98
					239, -- 98
					231, -- 98
					208, -- 98
					math.floor(150 + i % 3 * 40 + 0.5) -- 98
				)) -- 98
				nvg.Fill() -- 99
				i = i + 1 -- 93
			end -- 93
		end -- 93
		nvg.BeginPath() -- 103
		nvg.MoveTo( -- 104
			SC.x, -- 104
			Y(SC.y + 150) -- 104
		) -- 104
		nvg.QuadTo( -- 105
			SC.x + 260, -- 105
			Y(SC.y + 130), -- 105
			SC.x + 520, -- 105
			Y(SC.y + 144) -- 105
		) -- 105
		nvg.QuadTo( -- 106
			SC.x + 780, -- 106
			Y(SC.y + 138), -- 106
			SC.x + SC.w, -- 106
			Y(SC.y + 150) -- 106
		) -- 106
		nvg.LineTo( -- 107
			SC.x + SC.w, -- 107
			Y(SC.y + 196) -- 107
		) -- 107
		nvg.LineTo( -- 108
			SC.x, -- 108
			Y(SC.y + 196) -- 108
		) -- 108
		nvg.ClosePath() -- 109
		nvg.FillColor(Color(43, 62, 60, 235)) -- 110
		nvg.Fill() -- 110
		nvg.BeginPath() -- 113
		nvg.Rect( -- 114
			SC.x, -- 114
			Y(SC.y + 330), -- 114
			SC.w, -- 114
			134 -- 114
		) -- 114
		nvg.FillColor(Color(58, 74, 68, 255)) -- 115
		nvg.Fill() -- 115
		do -- 115
			local y = 232 -- 116
			while y < 330 do -- 116
				nvg.BeginPath() -- 117
				nvg.MoveTo( -- 118
					SC.x, -- 118
					Y(SC.y + y) -- 118
				) -- 118
				nvg.LineTo( -- 118
					SC.x + SC.w, -- 118
					Y(SC.y + y) -- 118
				) -- 118
				nvg.StrokeColor(Color(29, 44, 42, 90)) -- 119
				nvg.StrokeWidth(1) -- 119
				nvg.Stroke() -- 119
				y = y + 36 -- 116
			end -- 116
		end -- 116
		nvg.BeginPath() -- 122
		nvg.Rect( -- 123
			SC.x, -- 123
			Y(SC.y + 196), -- 123
			SC.w, -- 123
			4 -- 123
		) -- 123
		nvg.FillColor(Color(24, 36, 34, 180)) -- 124
		nvg.Fill() -- 124
		nvg.BeginPath() -- 127
		nvg.Rect( -- 128
			SC.x, -- 128
			Y(SC.y + 196), -- 128
			SC.w, -- 128
			12 -- 128
		) -- 128
		nvg.FillColor(Color(55, 69, 63, 255)) -- 129
		nvg.Fill() -- 129
		do -- 129
			local x = 4 -- 130
			while x < SC.w - 40 do -- 130
				do -- 130
					if x > 400 and x < 640 then -- 130
						goto __continue13 -- 131
					end -- 131
					nvg.BeginPath() -- 132
					nvg.Rect( -- 133
						SC.x + x, -- 133
						Y(SC.y + 184), -- 133
						34, -- 133
						12 -- 133
					) -- 133
					nvg.FillColor(Color(63, 78, 71, 255)) -- 134
					nvg.Fill() -- 134
					nvg.StrokeColor(Color(24, 36, 34, 180)) -- 135
					nvg.StrokeWidth(1.2) -- 135
					nvg.Stroke() -- 135
				end -- 135
				::__continue13:: -- 135
				x = x + 66 -- 130
			end -- 130
		end -- 130
		do -- 130
			local i = 0 -- 139
			while i < #XS do -- 139
				local x = SC.x + (XS[i + 1] or 0) -- 140
				local near = NEAR[i + 1] == true -- 141
				local w = near and 92 or 60 -- 142
				local h = near and 78 or 52 -- 142
				local top = SC.y + 196 - h -- 143
				nvg.BeginPath() -- 145
				nvg.MoveTo( -- 146
					x - w / 2 + 6, -- 146
					Y(SC.y + 196) -- 146
				) -- 146
				nvg.LineTo( -- 147
					x - w / 2, -- 147
					Y(top + 12) -- 147
				) -- 147
				nvg.LineTo( -- 148
					x + w / 2, -- 148
					Y(top + 12) -- 148
				) -- 148
				nvg.LineTo( -- 149
					x + w / 2 - 6, -- 149
					Y(SC.y + 196) -- 149
				) -- 149
				nvg.ClosePath() -- 150
				nvg.FillColor(Color(67, 82, 75, 255)) -- 151
				nvg.Fill() -- 151
				nvg.StrokeColor(Color(24, 36, 34, 215)) -- 152
				nvg.StrokeWidth(near and 1.8 or 1.4) -- 152
				nvg.Stroke() -- 152
				nvg.BeginPath() -- 154
				nvg.Rect( -- 155
					x - w / 2, -- 155
					Y(top + 12), -- 155
					w, -- 155
					12 -- 155
				) -- 155
				nvg.FillColor(Color(75, 90, 82, 255)) -- 156
				nvg.Fill() -- 156
				nvg.StrokeColor(Color(24, 36, 34, 215)) -- 157
				nvg.Stroke() -- 157
				local gr = near and 46 or 34 -- 159
				nvg.BeginPath() -- 160
				nvg.Circle( -- 161
					x, -- 161
					Y(top - 6), -- 161
					gr -- 161
				) -- 161
				nvg.FillPaint(nvg.RadialGradient( -- 162
					x, -- 162
					Y(top - 6), -- 162
					0, -- 162
					gr, -- 162
					Color(236, 180, 90, 140), -- 163
					Color(236, 180, 90, 0) -- 163
				)) -- 163
				nvg.Fill() -- 164
				local fh = near and 22 or 15 -- 166
				nvg.BeginPath() -- 167
				nvg.MoveTo( -- 168
					x - 7, -- 168
					Y(top + 2) -- 168
				) -- 168
				nvg.QuadTo( -- 169
					x - 9, -- 169
					Y(top - fh * 0.6), -- 169
					x, -- 169
					Y(top - fh) -- 169
				) -- 169
				nvg.QuadTo( -- 170
					x + 9, -- 170
					Y(top - fh * 0.6), -- 170
					x + 7, -- 170
					Y(top + 2) -- 170
				) -- 170
				nvg.ClosePath() -- 171
				nvg.FillColor(Color(236, 180, 90, 242)) -- 172
				nvg.Fill() -- 172
				nvg.StrokeColor(Color(24, 36, 34, 200)) -- 173
				nvg.StrokeWidth(1.2) -- 173
				nvg.Stroke() -- 173
				i = i + 1 -- 139
			end -- 139
		end -- 139
		local smokes = { -- 177
			{140, 150, 88}, -- 177
			{232, 150, 84}, -- 177
			{324, 150, 88}, -- 177
			{420, 118, 56}, -- 177
			{520, 96, 34}, -- 177
			{620, 118, 56}, -- 177
			{716, 150, 88}, -- 177
			{808, 150, 84}, -- 177
			{900, 150, 88} -- 177
		} -- 177
		do -- 177
			local i = 0 -- 178
			while i < #smokes do -- 178
				local sm = smokes[i + 1] -- 179
				nvg.BeginPath() -- 180
				nvg.MoveTo( -- 181
					SC.x + (sm[1] or 0), -- 181
					Y(SC.y + (sm[2] or 0)) -- 181
				) -- 181
				nvg.QuadTo( -- 182
					SC.x + (sm[1] or 0) - 14, -- 182
					Y(SC.y + ((sm[2] or 0) + (sm[3] or 0)) / 2), -- 182
					SC.x + (sm[1] or 0), -- 182
					Y(SC.y + (sm[3] or 0)) -- 182
				) -- 182
				nvg.StrokeColor(Color(142, 146, 130, 88)) -- 183
				nvg.StrokeWidth(i == 4 and 7 or 6) -- 184
				nvg.Stroke() -- 184
				i = i + 1 -- 178
			end -- 178
		end -- 178
		local img = tagImgs[fxKey] -- 188
		local sz = tagSize[fxKey] -- 189
		local spec0 = FXS[fxKey] -- 190
		if img ~= nil and sz ~= nil and spec0 ~= nil then -- 190
			local tw = sz[1] -- 192
			local th = sz[2] -- 192
			local tx0 = math.min(spec0.tag[1], SC.x + SC.w - tw - 8) -- 193
			local ty0 = spec0.tag[2] -- 194
			nvg.Save() -- 195
			nvg.Translate( -- 196
				tx0, -- 196
				Y(ty0 + th) -- 196
			) -- 196
			nvg.Scale(1, -1) -- 197
			nvg.BeginPath() -- 198
			nvg.Rect(0, -th, tw, th) -- 199
			nvg.FillPaint(nvg.ImagePattern( -- 200
				0, -- 200
				-th, -- 200
				tw, -- 200
				th, -- 200
				0, -- 200
				img, -- 200
				1 -- 200
			)) -- 200
			nvg.Fill() -- 201
			nvg.Restore() -- 202
			nvg.BeginPath() -- 204
			nvg.Rect( -- 205
				tx0, -- 205
				Y(ty0 + th), -- 205
				tw, -- 205
				th -- 205
			) -- 205
			nvg.StrokeColor(Color(163, 59, 42, 200)) -- 206
			nvg.StrokeWidth(2) -- 206
			nvg.Stroke() -- 206
		end -- 206
		return false -- 208
	end) -- 76
	local hd = DrawNode() -- 212
	hd:addTo(root) -- 213
	hd:drawSegment( -- 214
		Vec2( -- 214
			56, -- 214
			Y(HDR_LINE_Y) -- 214
		), -- 214
		Vec2( -- 214
			W - 56, -- 214
			Y(HDR_LINE_Y) -- 214
		), -- 214
		0.8, -- 214
		rgb(C_INK, 0.55) -- 214
	) -- 214
	hd:drawRect( -- 216
		Rect( -- 216
			56, -- 216
			Y(22 + 30), -- 216
			30, -- 216
			30 -- 216
		), -- 216
		C_VERM -- 216
	) -- 216
	hd:drawRect( -- 217
		Rect( -- 217
			56, -- 217
			Y(22 + 30), -- 217
			30, -- 217
			30 -- 217
		), -- 217
		Color(0, 0, 0, 0), -- 217
		2, -- 217
		rgb( -- 217
			Color(23, 51, 48, 255), -- 217
			0.9 -- 217
		) -- 217
	) -- 217
	local LS = 0.71 -- 219
	local function mkLabel(font, size, c, x, y, ax, ls) -- 220
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 221
		lb.color = c -- 222
		lb.anchor = Vec2(ax, 1) -- 223
		lb.scaleX = LS -- 224
		lb.scaleY = LS -- 224
		lb.position = Vec2( -- 225
			x, -- 225
			Y(y) + size -- 225
		) -- 225
		if ls > 0 then -- 225
			lb.spacing = math.floor(ls * 2 + 0.5) -- 226
		end -- 226
		lb:addTo(root) -- 227
		return lb -- 228
	end -- 220
	local sealTxt = mkLabel( -- 231
		FONT_B, -- 231
		17, -- 231
		C_CARD, -- 231
		71, -- 231
		43, -- 231
		0.5, -- 231
		0 -- 231
	) -- 231
	sealTxt.text = "肆" -- 232
	local hdl = mkLabel( -- 233
		FONT_R, -- 233
		18, -- 233
		C_INK2, -- 233
		96, -- 233
		42, -- 233
		0, -- 233
		0.4 -- 233
	) -- 233
	hdl.text = "四 · 敌台　关后" -- 234
	local frameDn = DrawNode() -- 237
	frameDn:addTo(root) -- 238
	frameDn:drawRect( -- 240
		Rect( -- 240
			SC.x + 9, -- 240
			Y(SC.y + 9 + SC.h), -- 240
			SC.w, -- 240
			SC.h -- 240
		), -- 240
		rgb( -- 240
			Color(36, 73, 70, 255), -- 240
			0.9 -- 240
		) -- 240
	) -- 240
	frameDn:drawRect( -- 241
		Rect( -- 241
			SC.x, -- 241
			Y(SC.y + SC.h), -- 241
			SC.w, -- 241
			SC.h -- 241
		), -- 241
		Color(0, 0, 0, 0), -- 241
		3, -- 241
		C_INK -- 241
	) -- 241
	frameDn:drawRect( -- 243
		Rect( -- 243
			SC.x - 1, -- 243
			Y(SC.y + 26), -- 243
			76, -- 243
			26 -- 243
		), -- 243
		C_VERM -- 243
	) -- 243
	local tagTxt = mkLabel( -- 245
		FONT_B, -- 245
		15, -- 245
		C_CARD, -- 245
		SC.x + 37, -- 245
		SC.y + 21, -- 245
		0.5, -- 245
		2.7 -- 245
	) -- 245
	tagTxt.text = "图一" -- 246
	tagImgs = { -- 249
		all = nvg.CreateImage(236, 40, "Image/StartUI/tag_all.png"), -- 250
		count = nvg.CreateImage(180, 40, "Image/StartUI/tag_count.png"), -- 251
		chain = nvg.CreateImage(168, 40, "Image/StartUI/tag_chain.png"), -- 252
		dawn = nvg.CreateImage(168, 40, "Image/StartUI/tag_dawn.png") -- 253
	} -- 253
	tagSize = {all = {236, 40}, count = {180, 40}, chain = {168, 40}, dawn = {168, 40}} -- 255
	fxKey = "all" -- 258
	local fxDn = DrawNode() -- 261
	fxDn:addTo(root) -- 262
	local fxTag = mkLabel( -- 263
		FONT_B, -- 263
		21, -- 263
		Color(142, 46, 31, 255), -- 263
		0, -- 263
		0, -- 263
		0, -- 263
		0 -- 263
	) -- 263
	local fxSmall = mkLabel( -- 264
		FONT_R, -- 264
		15, -- 264
		rgb(C_INK2, 0.9), -- 264
		0, -- 264
		0, -- 264
		0, -- 264
		0 -- 264
	) -- 264
	fxTag.text = "" -- 265
	fxSmall.text = "" -- 266
	FXS = {all = {box = {SC.x + 424, SC.y + 86, 200, 118}, tag = {SC.x + 640, SC.y + 54}, small = "烟一直没断"}, count = {tag = {SC.x + 686, SC.y + 46}, small = "你点着的 / 十二股烟"}, chain = {tag = {SC.x + 302, SC.y + 268}, small = "传到城里，援兵才出得动"}, dawn = {tag = {SC.x + 120, SC.y + 54}, small = "天快亮了"}} -- 270
	local cap = mkLabel( -- 278
		FONT_R, -- 278
		16, -- 278
		rgb(C_INK2, 0.82), -- 278
		0, -- 278
		0, -- 278
		0, -- 278
		0.4 -- 278
	) -- 278
	cap.text = "永昌堡 · 城墙上的一夜" -- 279
	cap.position = Vec2( -- 280
		W - 286 - 300, -- 280
		Y(462) + 16 -- 280
	) -- 280
	local wzShadow = DrawNode() -- 282
	wzShadow:addTo(root) -- 283
	local wzW = 250 -- 284
	local wzH = math.floor(wzW * 900 / 655 + 0.5) -- 284
	local wzX = W - 14 - wzW -- 284
	local wzBot = H - 18 -- 284
	wzShadow:drawEllipse( -- 285
		Vec2( -- 285
			wzX + wzW / 2, -- 285
			Y(wzBot + 6) -- 285
		), -- 285
		84, -- 285
		12, -- 285
		rgb(C_INK, 0.1) -- 285
	) -- 285
	local faceImgs = {} -- 286
	for ____, k in ipairs({ -- 287
		"laugh", -- 287
		"curvy", -- 287
		"dot", -- 287
		"wave", -- 287
		"smile", -- 287
		"dizzy" -- 287
	}) do -- 287
		local sp = Sprite(((S .. "face_") .. k) .. ".png") -- 288
		sp.size = Size(wzW, wzH) -- 289
		sp.anchor = Vec2(0, 1) -- 290
		sp.position = Vec2( -- 291
			wzX, -- 291
			Y(wzBot - wzH) -- 291
		) -- 291
		sp.visible = false -- 292
		sp:addTo(root) -- 293
		faceImgs[k] = sp -- 294
	end -- 294
	local sayDn = DrawNode() -- 298
	sayDn:addTo(root) -- 299
	sayDn:drawRect( -- 300
		Rect( -- 300
			SAY.x + 7, -- 300
			Y(SAY.y + 7 + SAY.h), -- 300
			SAY.w, -- 300
			SAY.h -- 300
		), -- 300
		rgb(C_INK, 0.94) -- 300
	) -- 300
	sayDn:drawRect( -- 301
		Rect( -- 301
			SAY.x, -- 301
			Y(SAY.y + SAY.h), -- 301
			SAY.w, -- 301
			SAY.h -- 301
		), -- 301
		C_CARD -- 301
	) -- 301
	sayDn:drawRect( -- 302
		Rect( -- 302
			SAY.x, -- 302
			Y(SAY.y + SAY.h), -- 302
			SAY.w, -- 302
			SAY.h -- 302
		), -- 302
		Color(0, 0, 0, 0), -- 302
		2.5, -- 302
		C_INK -- 302
	) -- 302
	sayDn:drawRect( -- 304
		Rect( -- 304
			SAY.x + 16, -- 304
			Y(SAY.y - 21 + 34), -- 304
			96, -- 304
			34 -- 304
		), -- 304
		C_VERM -- 304
	) -- 304
	sayDn:drawRect( -- 305
		Rect( -- 305
			SAY.x + 16, -- 305
			Y(SAY.y - 21 + 34), -- 305
			96, -- 305
			34 -- 305
		), -- 305
		Color(0, 0, 0, 0), -- 305
		2.5, -- 305
		C_INK -- 305
	) -- 305
	local pill = mkLabel( -- 307
		FONT_B, -- 307
		15, -- 307
		C_CARD, -- 307
		SAY.x + 16 + 48, -- 307
		SAY.y + 6, -- 307
		0.5, -- 307
		4.2 -- 307
	) -- 307
	pill.text = "王 梓" -- 308
	local body = mkLabel( -- 310
		FONT_R, -- 310
		31, -- 310
		C_INK, -- 310
		SAY.x + 34, -- 310
		SAY.y + 44, -- 310
		0, -- 310
		0.3 -- 310
	) -- 310
	body.text = "" -- 311
	local seqLb = mkLabel( -- 312
		FONT_R, -- 312
		15, -- 312
		rgb(C_INK2, 0.75), -- 312
		SAY.x + SAY.w - 22, -- 312
		SAY.y + 30, -- 312
		1, -- 312
		0 -- 312
	) -- 312
	seqLb.text = "01 / 06" -- 313
	local tipLb = mkLabel( -- 314
		FONT_R, -- 314
		16, -- 314
		rgb(C_INK, 0.68), -- 314
		SAY.x + SAY.w - 22, -- 314
		SAY.y + SAY.h - 26, -- 314
		1, -- 314
		0 -- 314
	) -- 314
	tipLb.text = "点击继续" -- 315
	local typing = false -- 318
	local shown = 0 -- 318
	local cur = "" -- 318
	local born = 0 -- 319
	local acc = 0 -- 320
	local function enterLine(i) -- 322
		lineIdx = i -- 323
		cur = LINES[i + 1].t -- 324
		shown = 0 -- 325
		acc = 0 -- 326
		typing = true -- 327
		body.text = "" -- 328
		seqLb.text = (((i + 1 < 10 and "0" or "") .. tostring(i + 1)) .. " / 0") .. tostring(#LINES) -- 329
		tipLb.text = i == #LINES - 1 and "点击重新开始" or "点击继续" -- 330
		local want = LINES[i + 1].face -- 332
		faceImgs.laugh.visible = want == "laugh" -- 333
		faceImgs.curvy.visible = want == "curvy" -- 334
		faceImgs.dot.visible = want == "dot" -- 335
		faceImgs.wave.visible = want == "wave" -- 336
		faceImgs.smile.visible = want == "smile" -- 337
		faceImgs.dizzy.visible = want == "dizzy" -- 338
		local spec = FXS[LINES[i + 1].fx] -- 340
		fxDn:clear() -- 341
		fxKey = LINES[i + 1].fx -- 342
		fxSmall.text = "" -- 343
		if spec ~= nil then -- 343
			local b = spec.box -- 345
			if b ~= nil then -- 345
				fxDn:drawRect( -- 347
					Rect( -- 347
						b[1], -- 347
						Y(b[2] + b[4]), -- 347
						b[3], -- 347
						b[4] -- 347
					), -- 347
					Color(0, 0, 0, 0), -- 347
					3, -- 347
					C_VERM -- 347
				) -- 347
			end -- 347
			fxTag.position = Vec2( -- 349
				spec.tag[1], -- 349
				Y(spec.tag[2]) + 21 -- 349
			) -- 349
			fxSmall.position = Vec2( -- 350
				spec.tag[1], -- 350
				Y(spec.tag[2] + 26) + 15 -- 350
			) -- 350
		end -- 350
		if LINES[i + 1].fx == "chain" then -- 350
			local y0 = SC.y + 132 -- 354
			local y1 = SC.y + 96 -- 354
			do -- 354
				local k = 0 -- 355
				while k < 12 do -- 355
					local t0 = k / 12 -- 356
					local t1 = (k + 0.5) / 12 -- 356
					local ax = SC.x + 150 + (512 - 150) * t0 -- 357
					local ay = y0 + (y1 - y0) * t0 -- 357
					local bx = SC.x + 150 + (512 - 150) * t1 -- 358
					local by = y0 + (y1 - y0) * t1 -- 358
					fxDn:drawSegment( -- 359
						Vec2( -- 359
							ax, -- 359
							Y(ay) -- 359
						), -- 359
						Vec2( -- 359
							bx, -- 359
							Y(by) -- 359
						), -- 359
						1.3, -- 359
						rgb(C_VERM, 0.8) -- 359
					) -- 359
					k = k + 1 -- 355
				end -- 355
			end -- 355
			do -- 355
				local k = 0 -- 361
				while k < 12 do -- 361
					local t0 = k / 12 -- 362
					local t1 = (k + 0.5) / 12 -- 362
					local ax = SC.x + 528 + (896 - 528) * t0 -- 363
					local ay = y1 + (y0 - y1) * t0 * 0.4 -- 363
					local bx = SC.x + 528 + (896 - 528) * t1 -- 364
					local by = y1 + (y0 - y1) * t1 * 0.4 -- 364
					fxDn:drawSegment( -- 365
						Vec2( -- 365
							ax, -- 365
							Y(ay) -- 365
						), -- 365
						Vec2( -- 365
							bx, -- 365
							Y(by) -- 365
						), -- 365
						1.3, -- 365
						rgb(C_VERM, 0.8) -- 365
					) -- 365
					k = k + 1 -- 361
				end -- 361
			end -- 361
		end -- 361
	end -- 322
	local function tick(dt) -- 371
		local d = math.min(0.05, dt) -- 372
		born = born + d -- 373
		if typing then -- 373
			acc = acc + d -- 375
			local n = math.floor(acc * (1 / 0.026)) -- 376
			if n ~= shown then -- 376
				shown = n -- 378
				local chars = {__TS__Spread(cur)} -- 379
				body.text = table.concat( -- 380
					__TS__ArraySlice(chars, 0, shown), -- 380
					"" -- 380
				) -- 380
				if shown >= #chars then -- 380
					typing = false -- 381
				end -- 381
			end -- 381
		end -- 381
		fxTag.opacity = typing and clamp(shown / 6, 0, 1) or 1 -- 384
		fxSmall.opacity = fxTag.opacity -- 385
		return false -- 386
	end -- 371
	root:schedule(tick) -- 388
	local finished = false -- 391
	local function finish() -- 392
		if finished then -- 392
			return -- 393
		end -- 393
		finished = true -- 394
		root:unschedule() -- 395
		frame:destroy() -- 396
		opts.onDone() -- 397
	end -- 392
	local function advance() -- 399
		if finished then -- 399
			return -- 400
		end -- 400
		if typing then -- 400
			typing = false -- 401
			body.text = cur -- 401
			return -- 401
		end -- 401
		if lineIdx + 1 < #LINES then -- 401
			enterLine(lineIdx + 1) -- 402
			return -- 402
		end -- 402
		finish() -- 403
	end -- 399
	frame.input:onTapBegan(function() -- 405
		advance() -- 405
	end) -- 405
	root:onKeyDown(function(key) -- 406
		if born < 0.25 then -- 406
			return true -- 407
		end -- 407
		if key == "Space" or key == "Return" then -- 407
			advance() -- 408
			return true -- 408
		end -- 408
		if key == "P" then -- 408
			finish() -- 409
			return true -- 409
		end -- 409
		return false -- 410
	end) -- 406
	enterLine(0) -- 413
	tick(0) -- 414
	print("[Level4Post] 关后页") -- 415
	return {destroy = function() -- 416
		root:unschedule() -- 417
		frame:destroy() -- 417
	end} -- 417
end -- 56
return ____exports -- 56