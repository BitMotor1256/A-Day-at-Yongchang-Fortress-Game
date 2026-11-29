-- [ts]: Level4Canvas.ts
local ____exports = {} -- 1
local STONES -- 1
local ____Dora = require("Dora") -- 10
local Color = ____Dora.Color -- 10
local Node = ____Dora.Node -- 10
local Size = ____Dora.Size -- 10
local Vec2 = ____Dora.Vec2 -- 10
local nvg = require("nvg") -- 15
local W = 1280 -- 17
local H = 800 -- 17
____exports.HDR_T = 18 -- 20
____exports.HDR_B = 68 -- 20
____exports.PLAY = {x = 112, y = 86, w = 1056, h = 514} -- 21
____exports.BAND = {y = 614, h = 186} -- 22
local PW = ____exports.PLAY.x + ____exports.PLAY.w -- 23
____exports.GROUND = 486 -- 26
____exports.HERO_X = 400 -- 27
local TOWER_W = 122 -- 28
local TOWER_H = 160 -- 28
local C = { -- 31
	paper = Color(237, 227, 200, 255), -- 32
	paper2 = Color(243, 234, 211, 255), -- 33
	sand = Color(212, 203, 171, 255), -- 34
	sandL = Color(227, 218, 186, 255), -- 35
	sandD = Color(197, 188, 156, 255), -- 36
	seam = Color(168, 159, 127, 255), -- 37
	teal = Color(90, 121, 104, 255), -- 38
	ink = Color(36, 73, 70, 255), -- 39
	deep = Color(23, 51, 48, 255), -- 40
	verm = Color(163, 59, 42, 255), -- 41
	gold = Color(176, 138, 66, 255), -- 42
	amber = Color(214, 150, 70, 255), -- 43
	ember = Color(236, 168, 84, 255), -- 44
	night = Color(26, 40, 48, 255) -- 45
} -- 45
local function clamp(v, a, b) -- 48
	return v < a and a or (v > b and b or v) -- 48
end -- 48
--- HTML 的 alpha 是 0–1，Dora 的 Color 第 4 参是 0–255
local function rgb(c, a) -- 50
	return Color( -- 50
		c.r, -- 50
		c.g, -- 50
		c.b, -- 50
		math.floor(clamp(a, 0, 1) * 255 + 0.5) -- 50
	) -- 50
end -- 50
local function mix(a, b, t) -- 51
	return Color(a.r + (b.r - a.r) * t, a.g + (b.g - a.g) * t, a.b + (b.b - a.b) * t, 255) -- 52
end -- 51
local function Y(v) -- 55
	return H - v -- 55
end -- 55
local function ridgeH(u, seed) -- 81
	local big = math.sin(u * 0.0029 + seed) -- 82
	local sp = 1 - math.abs(math.sin(u * 0.0061 + seed * 1.7)) -- 83
	local det = math.sin(u * 0.0173 + seed * 4.1) -- 84
	return clamp(0.46 + 0.26 * big + 0.34 * sp + 0.05 * det, 0.04, 1) -- 85
end -- 81
function ____exports.createCanvas(parent) -- 88
	local warnImg = nvg.CreateImage(260, 52, "Image/StartUI/warn_plate.png") -- 91
	local heroImgs = {} -- 92
	do -- 92
		local i = 0 -- 93
		while i < 4 do -- 93
			heroImgs[#heroImgs + 1] = nvg.CreateImage( -- 94
				144, -- 94
				138, -- 94
				("Image/wz_run/d" .. tostring(i)) .. ".png" -- 94
			) -- 94
			i = i + 1 -- 93
		end -- 93
	end -- 93
	local node = Node() -- 96
	node.size = Size(W, H) -- 97
	node.anchor = Vec2(0, 0) -- 98
	node.position = Vec2(0, 0) -- 99
	node:addTo(parent) -- 100
	local function rect(x, y, w, h, c) -- 103
		nvg.BeginPath() -- 104
		nvg.Rect( -- 104
			x, -- 104
			Y(y + h), -- 104
			w, -- 104
			h -- 104
		) -- 104
		nvg.FillColor(c) -- 104
		nvg.Fill() -- 104
	end -- 103
	local function strokeRect(x, y, w, h, c, lw) -- 106
		nvg.BeginPath() -- 107
		nvg.Rect( -- 107
			x, -- 107
			Y(y + h), -- 107
			w, -- 107
			h -- 107
		) -- 107
		nvg.StrokeColor(c) -- 107
		nvg.StrokeWidth(lw) -- 107
		nvg.Stroke() -- 107
	end -- 106
	local function circle(x, y, r, c) -- 109
		nvg.BeginPath() -- 110
		nvg.Circle( -- 110
			x, -- 110
			Y(y), -- 110
			r -- 110
		) -- 110
		nvg.FillColor(c) -- 110
		nvg.Fill() -- 110
	end -- 109
	local function ring(x, y, r0, r1, c) -- 112
		nvg.BeginPath() -- 113
		nvg.Circle( -- 113
			x, -- 113
			Y(y), -- 113
			r0 -- 113
		) -- 113
		nvg.StrokeColor(c) -- 113
		nvg.StrokeWidth(r1 - r0) -- 113
		nvg.Stroke() -- 113
	end -- 112
	local function ellipse(x, y, rx, ry, c) -- 115
		nvg.BeginPath() -- 116
		nvg.Ellipse( -- 116
			x, -- 116
			Y(y), -- 116
			rx, -- 116
			ry -- 116
		) -- 116
		nvg.FillColor(c) -- 116
		nvg.Fill() -- 116
	end -- 115
	local function line(x1, y1, x2, y2, c, lw) -- 118
		nvg.BeginPath() -- 119
		nvg.MoveTo( -- 119
			x1, -- 119
			Y(y1) -- 119
		) -- 119
		nvg.LineTo( -- 119
			x2, -- 119
			Y(y2) -- 119
		) -- 119
		nvg.StrokeColor(c) -- 120
		nvg.StrokeWidth(lw) -- 120
		nvg.Stroke() -- 120
	end -- 118
	local function text(s, x, y, size, c, bold, ls, align) -- 123
		nvg.Save() -- 124
		nvg.Translate( -- 125
			x, -- 125
			Y(y) -- 125
		) -- 125
		nvg.Scale(1, -1) -- 126
		nvg.FontFace(bold and "Font/SourceHanSerifSC-SemiBold.ttf" or "Font/SourceHanSerifSC-Regular.ttf") -- 127
		nvg.FontSize(size) -- 128
		nvg.TextAlign(align == "center" and "Center" or (align == "right" and "Right" or "Left"), "Baseline") -- 129
		nvg.TextLetterSpacing(ls) -- 130
		nvg.FillColor(c) -- 131
		nvg.Text(0, 0, s) -- 132
		nvg.TextLetterSpacing(0) -- 133
		nvg.Restore() -- 134
	end -- 123
	local function poly(pts, c) -- 136
		nvg.BeginPath() -- 137
		do -- 137
			local i = 0 -- 138
			while i < #pts do -- 138
				local p = pts[i + 1] -- 139
				if i == 0 then -- 139
					nvg.MoveTo( -- 140
						p[1], -- 140
						Y(p[2]) -- 140
					) -- 140
				else -- 140
					nvg.LineTo( -- 140
						p[1], -- 140
						Y(p[2]) -- 140
					) -- 140
				end -- 140
				i = i + 1 -- 138
			end -- 138
		end -- 138
		nvg.ClosePath() -- 142
		nvg.FillColor(c) -- 142
		nvg.Fill() -- 142
	end -- 136
	local function polyline(pts, lw, c, closed) -- 144
		nvg.BeginPath() -- 145
		do -- 145
			local i = 0 -- 146
			while i < #pts do -- 146
				local p = pts[i + 1] -- 147
				if i == 0 then -- 147
					nvg.MoveTo( -- 148
						p[1], -- 148
						Y(p[2]) -- 148
					) -- 148
				else -- 148
					nvg.LineTo( -- 148
						p[1], -- 148
						Y(p[2]) -- 148
					) -- 148
				end -- 148
				i = i + 1 -- 146
			end -- 146
		end -- 146
		if closed then -- 146
			nvg.ClosePath() -- 150
		end -- 150
		nvg.StrokeColor(c) -- 151
		nvg.StrokeWidth(lw) -- 151
		nvg.LineJoin("Round") -- 151
		nvg.Stroke() -- 151
	end -- 144
	local function halftone(x, y, w, h, c, a, r0, r1, step) -- 154
		do -- 154
			local yy = y -- 155
			while yy < y + h do -- 155
				do -- 155
					local k = (yy - y) / math.max(1, h) -- 156
					local rr = r0 + (r1 - r0) * k -- 157
					if rr <= 0.25 then -- 157
						goto __continue30 -- 158
					end -- 158
					do -- 158
						local xx = x -- 159
						while xx < x + w do -- 159
							circle( -- 159
								xx + step / 2, -- 159
								yy + step / 2, -- 159
								rr, -- 159
								rgb(c, a) -- 159
							) -- 159
							xx = xx + step -- 159
						end -- 159
					end -- 159
				end -- 159
				::__continue30:: -- 159
				yy = yy + step -- 155
			end -- 155
		end -- 155
	end -- 154
	local function drawSky(f) -- 164
		local n = f.night -- 165
		local g = nvg.LinearGradient( -- 167
			0, -- 167
			Y(____exports.PLAY.y), -- 167
			0, -- 167
			Y(____exports.GROUND), -- 167
			mix(C.paper2, C.night, n * 0.55), -- 168
			mix( -- 168
				mix(C.sand, C.gold, 0.3), -- 168
				C.night, -- 168
				n * 0.38 -- 168
			) -- 168
		) -- 168
		nvg.BeginPath() -- 169
		nvg.Rect( -- 169
			____exports.PLAY.x, -- 169
			Y(____exports.GROUND), -- 169
			____exports.PLAY.w, -- 169
			____exports.GROUND - ____exports.PLAY.y -- 169
		) -- 169
		nvg.FillPaint(g) -- 170
		nvg.Fill() -- 170
		local sunX = 920 - f.scroll * 0.04 -- 173
		local sunY = 210 - n * 70 -- 173
		if sunX > ____exports.PLAY.x - 120 then -- 173
			circle( -- 175
				sunX, -- 175
				sunY, -- 175
				62, -- 175
				rgb(C.paper2, 0.16 * (1 - n * 0.6)) -- 175
			) -- 175
			circle( -- 176
				sunX, -- 176
				sunY, -- 176
				26, -- 176
				rgb( -- 176
					mix(C.paper2, C.gold, 0.22), -- 176
					0.96 - n * 0.35 -- 176
				) -- 176
			) -- 176
			ring( -- 177
				sunX, -- 177
				sunY, -- 177
				25, -- 177
				2, -- 177
				rgb(C.ink, 0.26) -- 177
			) -- 177
		end -- 177
		do -- 177
			local L = 0 -- 181
			while L < 2 do -- 181
				local baseY = 380 + L * 46 -- 182
				local amp = 120 - L * 40 -- 183
				local cc = L == 0 and mix( -- 184
					mix(C.sandD, C.teal, 0.16), -- 185
					C.night, -- 185
					n * 0.5 -- 185
				) or mix( -- 185
					mix(C.sandD, C.deep, 0.1), -- 186
					C.night, -- 186
					n * 0.45 -- 186
				) -- 186
				local ridge = {} -- 187
				do -- 187
					local x = ____exports.PLAY.x -- 188
					while x <= PW do -- 188
						local u = x + f.scroll * (0.1 + L * 0.08) -- 189
						ridge[#ridge + 1] = { -- 190
							x, -- 190
							baseY - ridgeH(u, L * 2.3) * amp -- 190
						} -- 190
						x = x + 8 -- 188
					end -- 188
				end -- 188
				nvg.BeginPath() -- 192
				nvg.MoveTo( -- 193
					____exports.PLAY.x, -- 193
					Y(baseY) -- 193
				) -- 193
				for ____, p in ipairs(ridge) do -- 194
					nvg.LineTo( -- 194
						p[1], -- 194
						Y(p[2]) -- 194
					) -- 194
				end -- 194
				nvg.LineTo( -- 195
					PW, -- 195
					Y(____exports.GROUND) -- 195
				) -- 195
				nvg.LineTo( -- 195
					____exports.PLAY.x, -- 195
					Y(____exports.GROUND) -- 195
				) -- 195
				nvg.ClosePath() -- 195
				nvg.FillColor(rgb(cc, 0.92)) -- 196
				nvg.Fill() -- 196
				nvg.StrokeColor(rgb(C.ink, L == 0 and 0.34 or 0.55)) -- 197
				nvg.StrokeWidth(L == 0 and 2.2 or 3) -- 198
				nvg.Stroke() -- 198
				L = L + 1 -- 181
			end -- 181
		end -- 181
		do -- 181
			local par = 0.35 -- 203
			local stepW = 620 -- 203
			local base = ____exports.GROUND - 92 -- 203
			local off = f.scroll * par % stepW -- 204
			local cSil = rgb( -- 205
				mix(C.sandD, C.ink, 0.22), -- 205
				0.75 -- 205
			) -- 205
			do -- 205
				local i = -1 -- 206
				while i < 4 do -- 206
					do -- 206
						local x = ____exports.PLAY.x + i * stepW - off + 120 -- 207
						if x < ____exports.PLAY.x - 120 or x > PW + 120 then -- 207
							goto __continue44 -- 208
						end -- 208
						local w = 46 -- 209
						local hh = 54 -- 209
						poly({{x + 5, base}, {x - 2, base - hh}, {x + w + 2, base - hh}, {x + w - 5, base}}, cSil) -- 210
						rect( -- 211
							x + 4, -- 211
							base - hh - 8, -- 211
							14, -- 211
							9, -- 211
							cSil -- 211
						) -- 211
						rect( -- 212
							x + 26, -- 212
							base - hh - 8, -- 212
							14, -- 212
							9, -- 212
							cSil -- 212
						) -- 212
					end -- 212
					::__continue44:: -- 212
					i = i + 1 -- 206
				end -- 206
			end -- 206
		end -- 206
		if n > 0.25 then -- 206
			local sa = math.min(1, (n - 0.25) / 0.5) -- 218
			do -- 218
				local i = 0 -- 219
				while i < 46 do -- 219
					local sx0 = ((i * 137.5 + 40 - f.scroll * 0.04) % (____exports.PLAY.w + 80) + ____exports.PLAY.w + 80) % (____exports.PLAY.w + 80) -- 220
					local sy0 = ____exports.PLAY.y + 18 + i * 71 % 190 -- 221
					circle( -- 222
						____exports.PLAY.x + sx0, -- 222
						sy0, -- 222
						i % 5 == 0 and 1.7 or 1, -- 222
						rgb(C.paper2, 0.9 * sa) -- 222
					) -- 222
					i = i + 1 -- 219
				end -- 219
			end -- 219
		end -- 219
		do -- 219
			local i = 0 -- 227
			while i < 3 do -- 227
				do -- 227
					local cx = ((i * 520 - f.scroll * 0.05) % 1500 + 1500) % 1500 - 200 -- 228
					if cx < ____exports.PLAY.x - 200 or cx > PW + 200 then -- 228
						goto __continue50 -- 229
					end -- 229
					ellipse( -- 230
						cx, -- 230
						150 + i * 34, -- 230
						120, -- 230
						13, -- 230
						rgb(C.paper2, 0.45) -- 230
					) -- 230
					ellipse( -- 231
						cx + 70, -- 231
						146 + i * 34, -- 231
						78, -- 231
						9, -- 231
						rgb(C.paper2, 0.4) -- 231
					) -- 231
				end -- 231
				::__continue50:: -- 231
				i = i + 1 -- 227
			end -- 227
		end -- 227
	end -- 164
	local function drawRoad(f) -- 236
		rect( -- 237
			____exports.PLAY.x, -- 237
			____exports.GROUND, -- 237
			____exports.PLAY.w, -- 237
			____exports.PLAY.y + ____exports.PLAY.h - ____exports.GROUND, -- 237
			mix(C.sandL, C.night, f.night * 0.34) -- 237
		) -- 237
		do -- 237
			local y = ____exports.GROUND + 34 -- 238
			while y < ____exports.PLAY.y + ____exports.PLAY.h do -- 238
				line( -- 239
					____exports.PLAY.x, -- 239
					y, -- 239
					PW, -- 239
					y, -- 239
					rgb(C.seam, 0.5), -- 239
					1.6 -- 239
				) -- 239
				y = y + 34 -- 238
			end -- 238
		end -- 238
		do -- 238
			local r = 0 -- 241
			local y = ____exports.GROUND + 34 -- 241
			while y < ____exports.PLAY.y + ____exports.PLAY.h do -- 241
				local o = r * 46 - f.scroll % 92 -- 242
				do -- 242
					local x = ____exports.PLAY.x + o - 92 -- 243
					while x < PW do -- 243
						line( -- 244
							x, -- 244
							y, -- 244
							x, -- 244
							y + 34, -- 244
							rgb(C.seam, 0.34), -- 244
							1.4 -- 244
						) -- 244
						x = x + 92 -- 243
					end -- 243
				end -- 243
				do -- 243
					y = y + 34 -- 241
					r = r + 1 -- 241
				end -- 241
			end -- 241
		end -- 241
		line( -- 247
			____exports.PLAY.x, -- 247
			____exports.GROUND, -- 247
			PW, -- 247
			____exports.GROUND, -- 247
			rgb(C.ink, 0.92), -- 247
			5 -- 247
		) -- 247
		halftone( -- 248
			____exports.PLAY.x, -- 248
			____exports.GROUND + 4, -- 248
			____exports.PLAY.w, -- 248
			46, -- 248
			C.deep, -- 248
			0.1, -- 248
			1.6, -- 248
			0.4, -- 248
			12 -- 248
		) -- 248
	end -- 236
	local function drawTowers(f) -- 252
		local n = f.night -- 253
		for ____, t in ipairs(f.towers) do -- 254
			do -- 254
				local x = t.x - f.scroll -- 255
				if x < ____exports.PLAY.x - 200 or x > PW + 200 then -- 255
					goto __continue60 -- 256
				end -- 256
				local top = ____exports.GROUND - TOWER_H -- 257
				local w = TOWER_W -- 257
				poly( -- 260
					{{x + 8, ____exports.GROUND}, {x - 6, top + 16}, {x + w + 6, top + 16}, {x + w - 8, ____exports.GROUND}}, -- 260
					mix(C.sandL, C.night, n * 0.32) -- 261
				) -- 261
				polyline( -- 262
					{{x + 8, ____exports.GROUND}, {x - 6, top + 16}, {x + w + 6, top + 16}, {x + w - 8, ____exports.GROUND}}, -- 262
					4, -- 262
					rgb(C.ink, 0.95), -- 262
					true -- 262
				) -- 262
				if t.lit > 0 then -- 262
					local fade = math.min(1, t.lit / 2.4) -- 267
					local fx = x + w / 2 -- 268
					local fy = top - 26 -- 268
					circle( -- 269
						fx, -- 269
						fy, -- 269
						150 * 0.5, -- 269
						rgb(C.ember, 0.1 * fade) -- 269
					) -- 269
					circle( -- 270
						fx, -- 270
						fy, -- 270
						150 * 0.3, -- 270
						rgb(C.amber, 0.16 * fade) -- 270
					) -- 270
					local fl = 12 + math.sin(f.time * 11 + t.i) * 4 -- 271
					nvg.BeginPath() -- 272
					nvg.MoveTo( -- 273
						fx - 12, -- 273
						Y(fy + 18) -- 273
					) -- 273
					nvg.QuadTo( -- 274
						fx - 14, -- 274
						Y(fy - fl), -- 274
						fx, -- 274
						Y(fy - fl * 2.1) -- 274
					) -- 274
					nvg.QuadTo( -- 275
						fx + 14, -- 275
						Y(fy - fl), -- 275
						fx + 12, -- 275
						Y(fy + 18) -- 275
					) -- 275
					nvg.ClosePath() -- 276
					nvg.FillColor(rgb(C.ember, 0.96)) -- 277
					nvg.Fill() -- 277
					nvg.StrokeColor(rgb(C.ink, 0.9)) -- 278
					nvg.StrokeWidth(3) -- 278
					nvg.Stroke() -- 278
				end -- 278
				local capC = mix(C.sandL, C.paper2, 0.5) -- 282
				rect( -- 283
					x - 6, -- 283
					top, -- 283
					w + 12, -- 283
					18, -- 283
					capC -- 283
				) -- 283
				strokeRect( -- 284
					x - 6, -- 284
					top, -- 284
					w + 12, -- 284
					18, -- 284
					rgb(C.ink, 0.95), -- 284
					4 -- 284
				) -- 284
				do -- 284
					local i = 0 -- 285
					while i < 3 do -- 285
						rect( -- 286
							x + 2 + i * 40, -- 286
							top - 16, -- 286
							26, -- 286
							18, -- 286
							capC -- 286
						) -- 286
						strokeRect( -- 287
							x + 2 + i * 40, -- 287
							top - 16, -- 287
							26, -- 287
							18, -- 287
							rgb(C.ink, 0.95), -- 287
							3.4 -- 287
						) -- 287
						i = i + 1 -- 285
					end -- 285
				end -- 285
				halftone( -- 291
					x + w * 0.52, -- 291
					top + 20, -- 291
					w * 0.5, -- 291
					____exports.GROUND - top - 22, -- 291
					C.deep, -- 291
					0.13, -- 291
					1.8, -- 291
					0.5, -- 291
					11 -- 291
				) -- 291
				nvg.BeginPath() -- 294
				nvg.MoveTo( -- 295
					x + w / 2 - 16, -- 295
					Y(____exports.GROUND) -- 295
				) -- 295
				nvg.LineTo( -- 296
					x + w / 2 - 16, -- 296
					Y(____exports.GROUND - 34) -- 296
				) -- 296
				nvg.QuadTo( -- 297
					x + w / 2, -- 297
					Y(____exports.GROUND - 58), -- 297
					x + w / 2 + 16, -- 297
					Y(____exports.GROUND - 34) -- 297
				) -- 297
				nvg.LineTo( -- 298
					x + w / 2 + 16, -- 298
					Y(____exports.GROUND) -- 298
				) -- 298
				nvg.ClosePath() -- 299
				nvg.FillColor(rgb(C.deep, 0.9)) -- 300
				nvg.Fill() -- 300
				nvg.StrokeColor(rgb(C.ink, 0.95)) -- 301
				nvg.StrokeWidth(3) -- 301
				nvg.Stroke() -- 301
				if t.pop > 0 then -- 301
					local R0 = 46 + (1 - t.pop) * 40 -- 305
					nvg.BeginPath() -- 306
					do -- 306
						local k = 0 -- 307
						while k < 16 do -- 307
							local a = k / 16 * math.pi * 2 -- 308
							local rr = k % 2 == 0 and R0 or R0 * 0.42 -- 309
							local px = x + w / 2 + math.cos(a) * rr -- 310
							local py = top - 20 + math.sin(a) * rr * 0.86 -- 310
							if k == 0 then -- 310
								nvg.MoveTo( -- 311
									px, -- 311
									Y(py) -- 311
								) -- 311
							else -- 311
								nvg.LineTo( -- 311
									px, -- 311
									Y(py) -- 311
								) -- 311
							end -- 311
							k = k + 1 -- 307
						end -- 307
					end -- 307
					nvg.ClosePath() -- 313
					nvg.FillColor(rgb(C.ember, t.pop * 0.55)) -- 314
					nvg.Fill() -- 314
				end -- 314
			end -- 314
			::__continue60:: -- 314
		end -- 314
		local gx = 520 + 11 * 2440 + 40 - f.scroll -- 319
		if gx < PW + 120 and gx > ____exports.PLAY.x - 120 then -- 319
			line( -- 321
				gx, -- 321
				____exports.GROUND, -- 321
				gx, -- 321
				____exports.GROUND - 250, -- 321
				C.ink, -- 321
				4 -- 321
			) -- 321
			poly({{gx, ____exports.GROUND - 250}, {gx + 96, ____exports.GROUND - 232}, {gx, ____exports.GROUND - 206}}, C.verm) -- 322
			polyline( -- 323
				{{gx, ____exports.GROUND - 250}, {gx + 96, ____exports.GROUND - 232}, {gx, ____exports.GROUND - 206}}, -- 323
				3.4, -- 323
				rgb(C.ink, 0.95), -- 323
				true -- 323
			) -- 323
		end -- 323
	end -- 252
	local function drawProps(f) -- 328
		for ____, s in ipairs(STONES) do -- 329
			do -- 329
				local x = s.x - f.scroll -- 330
				if x < ____exports.PLAY.x - 120 or x > PW + 120 then -- 330
					goto __continue73 -- 331
				end -- 331
				local y = ____exports.GROUND -- 332
				poly({ -- 333
					{x, y}, -- 333
					{x + s.w * 0.2, y - s.h * 0.8}, -- 333
					{x + s.w * 0.5, y - s.h}, -- 333
					{x + s.w * 0.82, y - s.h * 0.7}, -- 334
					{x + s.w, y} -- 334
				}, C.sandD) -- 334
				polyline( -- 335
					{ -- 335
						{x, y}, -- 335
						{x + s.w * 0.2, y - s.h * 0.8}, -- 335
						{x + s.w * 0.5, y - s.h}, -- 335
						{x + s.w * 0.82, y - s.h * 0.7}, -- 336
						{x + s.w, y} -- 336
					}, -- 336
					4, -- 336
					rgb(C.ink, 0.95), -- 336
					true -- 336
				) -- 336
				halftone( -- 337
					x + s.w * 0.5, -- 337
					y - s.h * 0.8, -- 337
					s.w * 0.5, -- 337
					s.h * 0.8, -- 337
					C.deep, -- 337
					0.18, -- 337
					1.5, -- 337
					0.4, -- 337
					9 -- 337
				) -- 337
			end -- 337
			::__continue73:: -- 337
		end -- 337
		for ____, a in ipairs(f.arrows) do -- 340
			do -- 340
				if a.x > PW + 60 then -- 340
					goto __continue76 -- 341
				end -- 341
				nvg.BeginPath() -- 342
				do -- 342
					local i = 0 -- 343
					while i < 3 do -- 343
						nvg.MoveTo( -- 344
							a.x + 60 + i * 16, -- 344
							Y(a.y - 8 + i * 8) -- 344
						) -- 344
						nvg.LineTo( -- 345
							a.x + 136 + i * 16, -- 345
							Y(a.y - 8 + i * 8) -- 345
						) -- 345
						i = i + 1 -- 343
					end -- 343
				end -- 343
				nvg.StrokeColor(rgb(C.ink, 0.3)) -- 347
				nvg.StrokeWidth(2) -- 347
				nvg.Stroke() -- 347
				line( -- 348
					a.x + 62, -- 348
					a.y, -- 348
					a.x + 8, -- 348
					a.y, -- 348
					rgb(C.ink, 0.98), -- 348
					5 -- 348
				) -- 348
				poly({{a.x - 2, a.y}, {a.x + 18, a.y - 9}, {a.x + 18, a.y + 9}}, C.verm) -- 349
				polyline( -- 350
					{{a.x - 2, a.y}, {a.x + 18, a.y - 9}, {a.x + 18, a.y + 9}}, -- 350
					3, -- 350
					rgb(C.ink, 0.95), -- 350
					true -- 350
				) -- 350
				line( -- 351
					a.x + 52, -- 351
					a.y - 7, -- 351
					a.x + 68, -- 351
					a.y, -- 351
					rgb(C.paper2, 0.95), -- 351
					3.4 -- 351
				) -- 351
				line( -- 352
					a.x + 52, -- 352
					a.y + 7, -- 352
					a.x + 68, -- 352
					a.y, -- 352
					rgb(C.paper2, 0.95), -- 352
					3.4 -- 352
				) -- 352
			end -- 352
			::__continue76:: -- 352
		end -- 352
		for ____, pk in ipairs(f.picks) do -- 355
			do -- 355
				if pk.taken then -- 355
					goto __continue81 -- 356
				end -- 356
				local x = pk.x - f.scroll -- 357
				if x < ____exports.PLAY.x - 60 or x > PW + 60 then -- 357
					goto __continue81 -- 358
				end -- 358
				local bob = math.sin(f.time * 2.2 + pk.x * 0.01) * 3 -- 359
				local by = ____exports.GROUND - 4 + bob -- 360
				circle( -- 361
					x, -- 361
					by - 22, -- 361
					22, -- 361
					rgb(C.ember, 0.1) -- 361
				) -- 361
				ellipse( -- 362
					x, -- 362
					____exports.GROUND + 3, -- 362
					13, -- 362
					4, -- 362
					rgb(C.deep, 0.16) -- 362
				) -- 362
				poly( -- 363
					{ -- 363
						{x - 10, by}, -- 363
						{x - 15, by - 18}, -- 363
						{x - 6, by - 25}, -- 363
						{x + 6, by - 25}, -- 363
						{x + 15, by - 18}, -- 363
						{x + 10, by} -- 363
					}, -- 363
					mix(C.gold, C.sandD, 0.35) -- 363
				) -- 363
				polyline( -- 364
					{ -- 364
						{x - 10, by}, -- 364
						{x - 15, by - 18}, -- 364
						{x - 6, by - 25}, -- 364
						{x + 6, by - 25}, -- 364
						{x + 15, by - 18}, -- 364
						{x + 10, by} -- 364
					}, -- 364
					3.4, -- 364
					rgb(C.ink, 0.98), -- 364
					true -- 364
				) -- 364
				rect( -- 365
					x - 5, -- 365
					by - 29, -- 365
					10, -- 365
					4, -- 365
					rgb(C.deep, 0.85) -- 365
				) -- 365
				circle( -- 366
					x, -- 366
					by - 34, -- 366
					3.5, -- 366
					rgb(C.ember, 0.95) -- 366
				) -- 366
			end -- 366
			::__continue81:: -- 366
		end -- 366
		for ____, p in ipairs(f.parts) do -- 369
			local k = clamp(p.life / p.max, 0, 1) -- 370
			circle( -- 371
				p.x - f.scroll, -- 371
				p.y, -- 371
				p.r * (0.6 + k * 0.6), -- 371
				rgb(p.c, k * 0.9) -- 371
			) -- 371
		end -- 371
	end -- 328
	local function drawNight(f) -- 376
		local n = f.night -- 377
		if n <= 0.01 then -- 377
			return -- 378
		end -- 378
		local R0 = (300 + 340 * f.flash) * (0.55 + 0.45 * n) -- 379
		local cx = f.hero.x - f.scroll + 26 -- 380
		local cy = ____exports.GROUND - f.hero.y - 110 -- 380
		local g = nvg.RadialGradient( -- 382
			cx, -- 382
			Y(cy), -- 382
			R0, -- 382
			R0 * 2.6, -- 382
			Color(26, 40, 48, 0), -- 383
			Color( -- 383
				26, -- 383
				40, -- 383
				48, -- 383
				math.floor(235 * n + 0.5) -- 383
			) -- 383
		) -- 383
		nvg.BeginPath() -- 384
		nvg.Rect( -- 385
			____exports.PLAY.x, -- 385
			Y(____exports.PLAY.y + ____exports.PLAY.h), -- 385
			____exports.PLAY.w, -- 385
			____exports.PLAY.h -- 385
		) -- 385
		nvg.FillPaint(g) -- 386
		nvg.Fill() -- 386
	end -- 376
	local function drawHero(f) -- 392
		local img = heroImgs[clamp( -- 393
			math.floor(f.heroFrame), -- 393
			0, -- 393
			3 -- 393
		) + 1] -- 393
		if img == nil then -- 393
			return -- 394
		end -- 394
		local x = f.hero.x - f.scroll - 72 -- 395
		local footY = ____exports.GROUND - f.hero.y + 4 -- 396
		nvg.Save() -- 397
		nvg.Translate( -- 398
			x, -- 398
			Y(footY) -- 398
		) -- 398
		nvg.Scale(1, -1) -- 399
		nvg.BeginPath() -- 400
		nvg.Rect(0, -138, 144, 138) -- 401
		local pat = nvg.ImagePattern( -- 402
			0, -- 402
			-138, -- 402
			144, -- 402
			138, -- 402
			0, -- 402
			img, -- 402
			1 -- 402
		) -- 402
		nvg.FillPaint(pat) -- 403
		nvg.Fill() -- 404
		nvg.Restore() -- 405
	end -- 392
	local function drawHit(f) -- 409
		if f.hit <= 0.01 then -- 409
			return -- 410
		end -- 410
		local cx = f.hero.x - f.scroll -- 411
		local cy = ____exports.GROUND - 90 -- 411
		nvg.BeginPath() -- 412
		do -- 412
			local i = 0 -- 413
			while i < 26 do -- 413
				local a = i / 26 * math.pi * 2 -- 414
				local r0 = 70 + (1 - f.hit) * 90 -- 415
				local r1 = 330 + (1 - f.hit) * 340 -- 415
				nvg.MoveTo( -- 416
					cx + math.cos(a) * r0, -- 416
					Y(cy + math.sin(a) * r0) -- 416
				) -- 416
				nvg.LineTo( -- 417
					cx + math.cos(a) * r1, -- 417
					Y(cy + math.sin(a) * r1) -- 417
				) -- 417
				i = i + 1 -- 413
			end -- 413
		end -- 413
		nvg.StrokeColor(Color( -- 419
			163, -- 419
			59, -- 419
			42, -- 419
			math.floor(200 * f.hit + 0.5) -- 419
		)) -- 419
		nvg.StrokeWidth(5) -- 420
		nvg.Stroke() -- 420
	end -- 409
	local function drawWarnPlate(f) -- 424
		if f.hero.torch >= 0.28 then -- 424
			return -- 425
		end -- 425
		local crit = f.hero.torch < 0.12 -- 426
		local pulse = 0.5 + 0.5 * math.sin(f.time * (crit and 12 or 7)) -- 427
		local w = 260 -- 428
		local h = 52 -- 428
		local x0 = ____exports.PLAY.x + ____exports.PLAY.w / 2 - w / 2 -- 429
		local y0 = ____exports.PLAY.y + 20 -- 429
		rect( -- 431
			x0 + 7, -- 431
			y0 + 7, -- 431
			w, -- 431
			h, -- 431
			rgb(C.deep, 0.3) -- 431
		) -- 431
		strokeRect( -- 434
			x0, -- 434
			y0, -- 434
			w, -- 434
			h, -- 434
			rgb(C.verm, 0.8 + 0.2 * pulse), -- 434
			4.5 -- 434
		) -- 434
		nvg.Save() -- 436
		nvg.Translate( -- 437
			x0, -- 437
			Y(y0 + h) -- 437
		) -- 437
		nvg.Scale(1, -1) -- 438
		nvg.BeginPath() -- 439
		nvg.Rect(0, -h, w, h) -- 440
		nvg.FillPaint(nvg.ImagePattern( -- 441
			0, -- 441
			-h, -- 441
			w, -- 441
			h, -- 441
			0, -- 441
			warnImg, -- 441
			1 -- 441
		)) -- 441
		nvg.Fill() -- 442
		nvg.Restore() -- 443
	end -- 424
	local function paint(f) -- 447
		nvg.ApplyTransform(node) -- 448
		nvg.Save() -- 450
		nvg.Scissor( -- 451
			____exports.PLAY.x, -- 451
			Y(____exports.PLAY.y + ____exports.PLAY.h), -- 451
			____exports.PLAY.w, -- 451
			____exports.PLAY.h -- 451
		) -- 451
		if f.shake > 0.01 then -- 451
			local sh = f.shake * f.shake * 26 -- 454
			nvg.Translate( -- 455
				(math.random() - 0.5) * sh, -- 455
				(math.random() - 0.5) * sh -- 455
			) -- 455
		end -- 455
		drawSky(f) -- 457
		drawRoad(f) -- 458
		drawTowers(f) -- 459
		drawProps(f) -- 460
		drawHero(f) -- 461
		drawHit(f) -- 462
		drawNight(f) -- 463
		drawWarnPlate(f) -- 464
		nvg.Restore() -- 465
	end -- 447
	return { -- 468
		node = node, -- 469
		paint = function(____, f) -- 470
			paint(f) -- 470
		end, -- 470
		destroy = function() -- 471
			node:removeFromParent() -- 471
		end -- 471
	} -- 471
end -- 88
STONES = { -- 476
	{x = 950, w = 56, h = 34}, -- 477
	{x = 2450, w = 56, h = 34}, -- 477
	{x = 4140, w = 74, h = 96}, -- 477
	{x = 7520, w = 56, h = 34}, -- 478
	{x = 9210, w = 56, h = 34}, -- 478
	{x = 11090, w = 56, h = 34}, -- 478
	{x = 14280, w = 56, h = 34}, -- 479
	{x = 16160, w = 74, h = 96}, -- 479
	{x = 17660, w = 56, h = 34}, -- 479
	{x = 21230, w = 56, h = 34}, -- 480
	{x = 22730, w = 56, h = 34}, -- 480
	{x = 24420, w = 56, h = 34} -- 480
} -- 480
return ____exports -- 480