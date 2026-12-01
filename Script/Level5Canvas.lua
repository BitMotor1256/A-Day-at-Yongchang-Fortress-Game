-- [ts]: Level5Canvas.ts
local ____exports = {} -- 1
local halftone, drawAll, drawHeaderBar, drawPanel, drawTape, drawField, drawEnts, drawFx, imgAt, drawBuffChips, drawBanner, nvg, clamp, Y, ITEM_IMG, BUFF_IMG, BANNER_IMG -- 1
local ____Dora = require("Dora") -- 6
local Color = ____Dora.Color -- 6
local Node = ____Dora.Node -- 6
local Size = ____Dora.Size -- 6
local Vec2 = ____Dora.Vec2 -- 6
function halftone(x, y, w, h, col, a, r, step) -- 50
	nvg.FillColor(____exports.rgb(col, a)) -- 51
	do -- 51
		local yy = y + step -- 52
		while yy < y + h do -- 52
			do -- 52
				local xx = x + math.floor((yy - y) / step + 0.5) % 2 * step / 2 -- 53
				while xx < x + w do -- 53
					nvg.Rect( -- 54
						xx, -- 54
						Y(yy), -- 54
						r, -- 54
						r -- 54
					) -- 54
					xx = xx + step -- 53
				end -- 53
			end -- 53
			yy = yy + step -- 52
		end -- 52
	end -- 52
	nvg.Fill() -- 57
end -- 57
function drawAll(S, E) -- 95
	nvg.BeginPath() -- 97
	nvg.Rect( -- 97
		0, -- 97
		Y(660), -- 97
		____exports.W, -- 97
		590 -- 97
	) -- 97
	nvg.FillColor(____exports.C.paper) -- 97
	nvg.Fill() -- 97
	halftone( -- 98
		0, -- 98
		70, -- 98
		____exports.W, -- 98
		590, -- 98
		____exports.C.ink, -- 98
		0.05, -- 98
		1, -- 98
		26 -- 98
	) -- 98
	drawHeaderBar(S) -- 101
	drawPanel() -- 102
	drawField(S) -- 103
	if E ~= nil then -- 103
		drawEnts(E) -- 104
		drawFx(E.fx) -- 104
		drawBuffChips(E.buff) -- 104
	end -- 104
	drawBanner(S.trans) -- 105
	drawTape() -- 106
end -- 106
function drawHeaderBar(S) -- 110
	local BX2 = 470 -- 111
	local BY2 = ____exports.HDR_CY - 12 -- 111
	local BW2 = 280 -- 111
	local BH2 = 13 -- 111
	nvg.BeginPath() -- 112
	nvg.Rect( -- 112
		BX2, -- 112
		Y(BY2 + BH2), -- 112
		BW2, -- 112
		BH2 -- 112
	) -- 112
	nvg.FillColor(____exports.rgb(____exports.C.deep, 0.25)) -- 112
	nvg.Fill() -- 112
	nvg.BeginPath() -- 113
	nvg.Rect( -- 113
		BX2 + 1.5, -- 113
		Y(BY2 + BH2 - 1.5), -- 113
		(BW2 - 3) * (S.hp / S.hpMax), -- 113
		BH2 - 3 -- 113
	) -- 113
	nvg.FillColor(____exports.C.ember) -- 114
	nvg.Fill() -- 114
	do -- 114
		local k = 4 -- 115
		while k < S.hpMax do -- 115
			local tx = BX2 + BW2 / S.hpMax * k -- 116
			nvg.BeginPath() -- 117
			nvg.MoveTo( -- 117
				tx, -- 117
				Y(BY2 + 2) -- 117
			) -- 117
			nvg.LineTo( -- 117
				tx, -- 117
				Y(BY2 + BH2 - 2) -- 117
			) -- 117
			nvg.StrokeColor(____exports.rgb(____exports.C.paper2, 0.85)) -- 118
			nvg.StrokeWidth(1.6) -- 118
			nvg.Stroke() -- 118
			k = k + 4 -- 115
		end -- 115
	end -- 115
	nvg.BeginPath() -- 120
	nvg.Rect( -- 120
		BX2, -- 120
		Y(BY2 + BH2), -- 120
		BW2, -- 120
		BH2 -- 120
	) -- 120
	nvg.StrokeColor(____exports.C.ink) -- 120
	nvg.StrokeWidth(2) -- 120
	nvg.Stroke() -- 120
	do -- 120
		local i = 0 -- 123
		while i < 5 do -- 123
			local hx = 936 + i * 24 -- 124
			local hy = ____exports.HDR_CY - 9 -- 124
			local on = i < S.hearts -- 125
			nvg.BeginPath() -- 126
			nvg.Rect( -- 126
				hx, -- 126
				Y(hy + 18), -- 126
				18, -- 126
				18 -- 126
			) -- 126
			nvg.FillColor(on and ____exports.C.verm or ____exports.rgb(____exports.C.deep, 0.16)) -- 127
			nvg.Fill() -- 127
			nvg.BeginPath() -- 128
			nvg.Rect( -- 128
				hx, -- 128
				Y(hy + 18), -- 128
				18, -- 128
				18 -- 128
			) -- 128
			nvg.StrokeColor(on and ____exports.C.deep or ____exports.rgb(____exports.C.deep, 0.35)) -- 129
			nvg.StrokeWidth(2) -- 129
			nvg.Stroke() -- 129
			if on then -- 129
				nvg.BeginPath() -- 131
				nvg.Rect( -- 131
					hx + 3, -- 131
					Y(hy + 6), -- 131
					12, -- 131
					3 -- 131
				) -- 131
				nvg.FillColor(____exports.rgb(____exports.C.paper2, 0.55)) -- 131
				nvg.Fill() -- 131
			end -- 131
			i = i + 1 -- 123
		end -- 123
	end -- 123
end -- 123
function drawPanel() -- 142
	nvg.BeginPath() -- 143
	nvg.Rect( -- 143
		____exports.PLAY.x, -- 143
		Y(____exports.PLAY.y + ____exports.PLAY.h), -- 143
		____exports.PLAY.w, -- 143
		____exports.PLAY.h -- 143
	) -- 143
	nvg.FillColor(____exports.mix(____exports.C.sand, ____exports.C.paper2, 0.5)) -- 144
	nvg.Fill() -- 144
	halftone( -- 145
		____exports.PLAY.x, -- 145
		____exports.PLAY.y, -- 145
		____exports.PLAY.w, -- 145
		____exports.PLAY.h, -- 145
		____exports.C.ink, -- 145
		0.05, -- 145
		1, -- 145
		22 -- 145
	) -- 145
	nvg.BeginPath() -- 146
	nvg.Rect( -- 146
		____exports.PLAY.x + 2.5, -- 146
		Y(____exports.PLAY.y + ____exports.PLAY.h - 2.5), -- 146
		____exports.PLAY.w - 5, -- 146
		____exports.PLAY.h - 5 -- 146
	) -- 146
	nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.96)) -- 147
	nvg.StrokeWidth(5) -- 147
	nvg.Stroke() -- 147
	nvg.BeginPath() -- 148
	nvg.Rect( -- 148
		____exports.PLAY.x - 3, -- 148
		Y(____exports.PLAY.y + ____exports.PLAY.h + 3), -- 148
		____exports.PLAY.w + 6, -- 148
		____exports.PLAY.h + 6 -- 148
	) -- 148
	nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.16)) -- 149
	nvg.StrokeWidth(1.5) -- 149
	nvg.Stroke() -- 149
end -- 149
function drawTape() -- 152
	for ____, t in ipairs({{____exports.PLAY.x + 16, ____exports.PLAY.y + 4, -0.16}, {____exports.PLAY.x + ____exports.PLAY.w - 120, ____exports.PLAY.y + 6, 0.12}}) do -- 153
		nvg.Save() -- 154
		nvg.Translate( -- 155
			t[1] + 44, -- 155
			Y(t[2]) -- 155
		) -- 155
		nvg.Rotate(t[3]) -- 156
		nvg.BeginPath() -- 157
		nvg.Rect(-44, -11, 88, 22) -- 157
		nvg.FillColor(____exports.rgb(____exports.C.paper2, 0.82)) -- 157
		nvg.Fill() -- 157
		nvg.BeginPath() -- 158
		nvg.Rect(-44, -11, 88, 22) -- 158
		nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.1)) -- 158
		nvg.StrokeWidth(1) -- 158
		nvg.Stroke() -- 158
		nvg.Restore() -- 159
	end -- 159
end -- 159
function drawField(S) -- 163
	nvg.BeginPath() -- 165
	nvg.Rect( -- 165
		____exports.FX, -- 165
		Y(____exports.FY + ____exports.FH), -- 165
		____exports.FW, -- 165
		____exports.FH -- 165
	) -- 165
	nvg.FillColor(____exports.mix(____exports.C.sandL, ____exports.C.paper2, 0.45)) -- 166
	nvg.Fill() -- 166
	halftone( -- 167
		____exports.FX, -- 167
		____exports.FY, -- 167
		____exports.FW, -- 167
		____exports.FH, -- 167
		____exports.C.ink, -- 167
		0.04, -- 167
		1, -- 167
		24 -- 167
	) -- 167
	do -- 167
		local r = 0 -- 168
		while r <= ____exports.ROWS do -- 168
			local y = ____exports.FY + r * ____exports.CELL -- 169
			nvg.BeginPath() -- 170
			nvg.MoveTo( -- 170
				____exports.FX, -- 170
				Y(y + 0.5) -- 170
			) -- 170
			nvg.LineTo( -- 170
				____exports.FX + ____exports.FW, -- 170
				Y(y + 0.5) -- 170
			) -- 170
			nvg.StrokeColor(____exports.rgb(____exports.C.seam, 0.45)) -- 171
			nvg.StrokeWidth(1.1) -- 171
			nvg.Stroke() -- 171
			do -- 171
				local c = r % 2 == 1 and 0 or 1 -- 172
				while c <= ____exports.COLS do -- 172
					nvg.BeginPath() -- 173
					nvg.MoveTo( -- 173
						____exports.FX + c * ____exports.CELL + 0.5, -- 173
						Y(y) -- 173
					) -- 173
					nvg.LineTo( -- 173
						____exports.FX + c * ____exports.CELL + 0.5, -- 173
						Y(y + ____exports.CELL) -- 173
					) -- 173
					nvg.Stroke() -- 174
					c = c + 2 -- 172
				end -- 172
			end -- 172
			r = r + 1 -- 168
		end -- 168
	end -- 168
	for ____, side in ipairs({-1, 1}) do -- 179
		local x0 = side == -1 and ____exports.FX - ____exports.LW or ____exports.FX + ____exports.FW -- 180
		nvg.BeginPath() -- 181
		nvg.Rect( -- 181
			x0, -- 181
			Y(____exports.FY + ____exports.FH + 4), -- 181
			____exports.LW, -- 181
			____exports.FH + 30 -- 181
		) -- 181
		nvg.FillColor(____exports.mix(____exports.C.sandD, ____exports.C.deep, 0.26)) -- 182
		nvg.Fill() -- 182
		nvg.BeginPath() -- 183
		nvg.Rect( -- 183
			x0 + 3, -- 183
			Y(____exports.FY + ____exports.FH + 2), -- 183
			____exports.LW - 6, -- 183
			____exports.FH + 24 -- 183
		) -- 183
		nvg.FillColor(____exports.mix(____exports.C.sandL, ____exports.C.paper2, 0.55)) -- 184
		nvg.Fill() -- 184
		do -- 184
			local y = ____exports.FY - 4 -- 185
			while y < ____exports.FY + ____exports.FH + 2 do -- 185
				nvg.BeginPath() -- 186
				nvg.MoveTo( -- 186
					x0 + 3.5, -- 186
					Y(y) -- 186
				) -- 186
				nvg.LineTo( -- 186
					x0 + ____exports.LW - 3.5, -- 186
					Y(y) -- 186
				) -- 186
				nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.14)) -- 187
				nvg.StrokeWidth(1) -- 187
				nvg.Stroke() -- 187
				y = y + 16 -- 185
			end -- 185
		end -- 185
		do -- 185
			local y = ____exports.FY - 16 -- 189
			while y < ____exports.FY + ____exports.FH + 2 do -- 189
				nvg.BeginPath() -- 190
				nvg.MoveTo( -- 190
					x0 + ____exports.LW / 2, -- 190
					Y(y) -- 190
				) -- 190
				nvg.LineTo( -- 190
					x0 + ____exports.LW / 2, -- 190
					Y(y + 5) -- 190
				) -- 190
				nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.24)) -- 191
				nvg.StrokeWidth(1.2) -- 191
				nvg.Stroke() -- 191
				y = y + 12 -- 189
			end -- 189
		end -- 189
		do -- 189
			local y = ____exports.FY - 24 -- 193
			while y < ____exports.FY + ____exports.FH + 2 do -- 193
				local bx = side == -1 and x0 - 7 or x0 + ____exports.LW -- 194
				nvg.BeginPath() -- 195
				nvg.Rect( -- 195
					bx, -- 195
					Y(y + 17), -- 195
					7, -- 195
					17 -- 195
				) -- 195
				nvg.FillColor(____exports.mix(____exports.C.sandD, ____exports.C.paper2, 0.18)) -- 195
				nvg.Fill() -- 195
				nvg.BeginPath() -- 196
				nvg.Rect( -- 196
					bx, -- 196
					Y(y + 17), -- 196
					7, -- 196
					17 -- 196
				) -- 196
				nvg.StrokeColor(____exports.C.ink) -- 196
				nvg.StrokeWidth(1.8) -- 196
				nvg.Stroke() -- 196
				y = y + 30 -- 193
			end -- 193
		end -- 193
		nvg.BeginPath() -- 198
		nvg.Rect( -- 198
			x0, -- 198
			Y(____exports.FY + ____exports.FH + 4), -- 198
			____exports.LW, -- 198
			____exports.FH + 30 -- 198
		) -- 198
		nvg.StrokeColor(____exports.C.ink) -- 199
		nvg.StrokeWidth(2.6) -- 199
		nvg.Stroke() -- 199
	end -- 199
	local gy = ____exports.FY - 26 -- 203
	local ww = 110 -- 203
	local wx0 = ____exports.FX + ____exports.FW / 2 - ww / 2 -- 203
	nvg.BeginPath() -- 204
	nvg.Rect( -- 204
		____exports.FX - ____exports.LW, -- 204
		Y(gy + 26), -- 204
		____exports.FW + ____exports.LW * 2, -- 204
		26 -- 204
	) -- 204
	nvg.FillColor(____exports.mix(____exports.C.sandD, ____exports.C.deep, 0.26)) -- 205
	nvg.Fill() -- 205
	nvg.BeginPath() -- 206
	nvg.Rect( -- 206
		____exports.FX - ____exports.LW, -- 206
		Y(gy + 26), -- 206
		____exports.FW + ____exports.LW * 2, -- 206
		26 -- 206
	) -- 206
	nvg.StrokeColor(____exports.C.ink) -- 207
	nvg.StrokeWidth(2.8) -- 207
	nvg.Stroke() -- 207
	nvg.BeginPath() -- 208
	nvg.Rect( -- 208
		wx0, -- 208
		Y(gy + 26), -- 208
		ww, -- 208
		26 -- 208
	) -- 208
	nvg.FillColor(____exports.C.deep) -- 208
	nvg.Fill() -- 208
	nvg.BeginPath() -- 209
	nvg.Rect( -- 209
		wx0, -- 209
		Y(gy + 26), -- 209
		ww, -- 209
		26 -- 209
	) -- 209
	nvg.StrokeColor(____exports.C.ink) -- 209
	nvg.StrokeWidth(2.4) -- 209
	nvg.Stroke() -- 209
	for ____, sgn in ipairs({-1, 1}) do -- 210
		nvg.Save() -- 211
		nvg.Translate( -- 212
			____exports.FX + ____exports.FW / 2 + sgn * ww / 2, -- 212
			Y(gy) -- 212
		) -- 212
		nvg.Rotate(sgn * 0.62) -- 213
		nvg.BeginPath() -- 214
		nvg.Rect(-4.5, 0, 9, 18) -- 214
		nvg.FillColor(____exports.mix(____exports.C.deep, ____exports.C.ink, 0.15)) -- 214
		nvg.Fill() -- 214
		nvg.BeginPath() -- 215
		nvg.Rect(-4.5, 0, 9, 18) -- 215
		nvg.StrokeColor(____exports.C.ink) -- 215
		nvg.StrokeWidth(2) -- 215
		nvg.Stroke() -- 215
		nvg.BeginPath() -- 216
		nvg.Circle(0, 10, 1.7) -- 216
		nvg.FillColor(____exports.C.gold) -- 216
		nvg.Fill() -- 216
		nvg.BeginPath() -- 217
		nvg.Circle(0, 4, 1.7) -- 217
		nvg.FillColor(____exports.C.gold) -- 217
		nvg.Fill() -- 217
		nvg.Restore() -- 218
	end -- 218
	nvg.Save() -- 221
	nvg.BeginPath() -- 222
	nvg.MoveTo( -- 223
		wx0, -- 223
		Y(gy + 26) -- 223
	) -- 223
	nvg.LineTo( -- 223
		wx0 + ww, -- 223
		Y(gy + 26) -- 223
	) -- 223
	nvg.LineTo( -- 224
		wx0 + ww + 36, -- 224
		Y(gy + 26 + 130) -- 224
	) -- 224
	nvg.LineTo( -- 224
		wx0 - 36, -- 224
		Y(gy + 26 + 130) -- 224
	) -- 224
	nvg.ClosePath() -- 225
	nvg.FillPaint(nvg.LinearGradient( -- 226
		0, -- 226
		Y(gy + 26), -- 226
		0, -- 226
		Y(gy + 26 + 130), -- 226
		____exports.rgb(____exports.C.ember, 0.2), -- 226
		____exports.rgb(____exports.C.ember, 0) -- 226
	)) -- 226
	nvg.Fill() -- 227
	nvg.Restore() -- 228
	local by = ____exports.WALL_Y -- 231
	nvg.BeginPath() -- 232
	nvg.Rect( -- 232
		____exports.FX - ____exports.LW, -- 232
		Y(by + ____exports.BW), -- 232
		____exports.FW + ____exports.LW * 2, -- 232
		____exports.BW -- 232
	) -- 232
	nvg.FillColor(____exports.mix(____exports.C.sandD, ____exports.C.deep, 0.26)) -- 233
	nvg.Fill() -- 233
	nvg.BeginPath() -- 234
	nvg.Rect( -- 234
		____exports.FX - ____exports.LW + 3, -- 234
		Y(by + ____exports.BWALK - 7), -- 234
		____exports.FW + ____exports.LW * 2 - 6, -- 234
		____exports.BWALK - 5 -- 234
	) -- 234
	nvg.FillColor(____exports.mix(____exports.C.sandL, ____exports.C.paper2, 0.55)) -- 235
	nvg.Fill() -- 235
	do -- 235
		local x = ____exports.FX - ____exports.LW + 12 -- 236
		while x < ____exports.FX + ____exports.FW + ____exports.LW - 8 do -- 236
			nvg.BeginPath() -- 237
			nvg.MoveTo( -- 237
				x + 0.5, -- 237
				Y(by + 3) -- 237
			) -- 237
			nvg.LineTo( -- 237
				x + 0.5, -- 237
				Y(by + ____exports.BWALK - 2) -- 237
			) -- 237
			nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.14)) -- 238
			nvg.StrokeWidth(1) -- 238
			nvg.Stroke() -- 238
			x = x + 16 -- 236
		end -- 236
	end -- 236
	local teeth = {} -- 240
	local teethSpan = ____exports.FX + ____exports.FW + ____exports.LW - 20 - (____exports.FX - ____exports.LW + 6) -- 242
	local teethStep = teethSpan / 24 -- 243
	do -- 243
		local i2 = 0 -- 244
		while i2 < 24 do -- 244
			teeth[#teeth + 1] = ____exports.FX - ____exports.LW + 6 + i2 * teethStep -- 244
			i2 = i2 + 1 -- 244
		end -- 244
	end -- 244
	local lost = math.max(0, S.hpMax - S.hp) -- 245
	local perHP = #teeth / S.hpMax -- 246
	do -- 246
		local i = 0 -- 247
		while i < #teeth do -- 247
			local x = teeth[i + 1] -- 248
			if i < lost * perHP then -- 248
				nvg.BeginPath() -- 250
				nvg.Rect( -- 250
					x, -- 250
					Y(by + ____exports.BWALK + 15), -- 250
					20, -- 250
					9 -- 250
				) -- 250
				nvg.FillColor(____exports.mix(____exports.C.sandD, ____exports.C.deep, 0.42)) -- 251
				nvg.Fill() -- 251
				nvg.BeginPath() -- 252
				nvg.Rect( -- 252
					x, -- 252
					Y(by + ____exports.BWALK + 15), -- 252
					20, -- 252
					9 -- 252
				) -- 252
				nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.55)) -- 253
				nvg.StrokeWidth(1.6) -- 253
				nvg.Stroke() -- 253
			else -- 253
				nvg.BeginPath() -- 255
				nvg.Rect( -- 255
					x, -- 255
					Y(by + ____exports.BWALK + 15), -- 255
					20, -- 255
					15 -- 255
				) -- 255
				nvg.FillColor(____exports.mix(____exports.C.sandD, ____exports.C.paper2, 0.18)) -- 256
				nvg.Fill() -- 256
				nvg.BeginPath() -- 257
				nvg.Rect( -- 257
					x, -- 257
					Y(by + ____exports.BWALK + 15), -- 257
					20, -- 257
					15 -- 257
				) -- 257
				nvg.StrokeColor(____exports.C.ink) -- 258
				nvg.StrokeWidth(2) -- 258
				nvg.Stroke() -- 258
			end -- 258
			i = i + 1 -- 247
		end -- 247
	end -- 247
	nvg.BeginPath() -- 261
	nvg.Rect( -- 261
		____exports.FX - ____exports.LW, -- 261
		Y(by + ____exports.BW), -- 261
		____exports.FW + ____exports.LW * 2, -- 261
		____exports.BW -- 261
	) -- 261
	nvg.StrokeColor(____exports.C.ink) -- 262
	nvg.StrokeWidth(3) -- 262
	nvg.Stroke() -- 262
	for ____, sx in ipairs({____exports.FX + 120, ____exports.FX + ____exports.FW / 2, ____exports.FX + ____exports.FW - 120}) do -- 263
		nvg.BeginPath() -- 264
		nvg.Rect( -- 264
			sx - 5, -- 264
			Y(by + ____exports.BW + 8), -- 264
			10, -- 264
			8 -- 264
		) -- 264
		nvg.FillColor(____exports.C.deep) -- 264
		nvg.Fill() -- 264
		nvg.BeginPath() -- 265
		nvg.Rect( -- 265
			sx - 5, -- 265
			Y(by + ____exports.BW + 8), -- 265
			10, -- 265
			8 -- 265
		) -- 265
		nvg.StrokeColor(____exports.C.ink) -- 266
		nvg.StrokeWidth(1.6) -- 266
		nvg.Stroke() -- 266
	end -- 266
end -- 266
function drawEnts(E) -- 277
	for ____, k in ipairs(E.rocks) do -- 280
		local x = ____exports.FX + k.c * ____exports.CELL + ____exports.CELL / 2 -- 281
		local y = ____exports.FY + k.r * ____exports.CELL + ____exports.CELL / 2 -- 281
		local w = ____exports.CELL * 0.7 -- 282
		local h = ____exports.CELL * 0.56 -- 282
		local left = x - w / 2 -- 283
		local top = y - h / 2 -- 283
		local dmg = clamp((k.max == nil and 4 or k.max) - k.hp, 0, 3) -- 284
		local base = k.poison and ____exports.mix(____exports.C.deep, ____exports.C.verm, 0.3) or ____exports.mix(____exports.C.sandD, ____exports.C.deep, 0.28 - dmg * 0.03) -- 285
		nvg.BeginPath() -- 286
		nvg.Rect( -- 286
			left, -- 286
			Y(top + h), -- 286
			w, -- 286
			h -- 286
		) -- 286
		nvg.FillColor(base) -- 287
		nvg.Fill() -- 287
		nvg.BeginPath() -- 288
		nvg.Rect( -- 288
			left, -- 288
			Y(top + h), -- 288
			w, -- 288
			h -- 288
		) -- 288
		nvg.StrokeColor(____exports.C.ink) -- 289
		nvg.StrokeWidth(2) -- 289
		nvg.Stroke() -- 289
		nvg.BeginPath() -- 291
		nvg.Rect( -- 291
			left + 1.5, -- 291
			Y(top + h * 0.3), -- 291
			w - 3, -- 291
			h * 0.22 -- 291
		) -- 291
		nvg.FillColor(____exports.rgb(____exports.C.paper2, k.poison and 0.1 or 0.45)) -- 292
		nvg.Fill() -- 292
		if k.poison then -- 292
			nvg.BeginPath() -- 295
			nvg.MoveTo( -- 296
				left + w * 0.25, -- 296
				Y(top + h * 0.75) -- 296
			) -- 296
			nvg.LineTo( -- 296
				left + w * 0.5, -- 296
				Y(top + h * 0.45) -- 296
			) -- 296
			nvg.LineTo( -- 297
				left + w * 0.72, -- 297
				Y(top + h * 0.2) -- 297
			) -- 297
			nvg.StrokeColor(____exports.rgb(____exports.C.ember, 0.95)) -- 298
			nvg.StrokeWidth(1.8) -- 298
			nvg.Stroke() -- 298
			nvg.BeginPath() -- 299
			nvg.MoveTo( -- 300
				x, -- 300
				Y(top - 8) -- 300
			) -- 300
			nvg.QuadTo( -- 300
				x + 5, -- 300
				Y(top - 2), -- 300
				x, -- 300
				Y(top + 3) -- 300
			) -- 300
			nvg.QuadTo( -- 301
				x - 5, -- 301
				Y(top - 2), -- 301
				x, -- 301
				Y(top - 8) -- 301
			) -- 301
			nvg.FillColor(____exports.rgb(____exports.C.ember, 0.9)) -- 302
			nvg.Fill() -- 302
		end -- 302
		local cracks = {{ -- 306
			0.3, -- 307
			0.15, -- 307
			0.45, -- 307
			0.45, -- 307
			0.35, -- 307
			0.8 -- 307
		}, { -- 307
			0.72, -- 308
			0.12, -- 308
			0.55, -- 308
			0.42, -- 308
			0.68, -- 308
			0.72 -- 308
		}, { -- 308
			0.2, -- 309
			0.55, -- 309
			0.48, -- 309
			0.62, -- 309
			0.62, -- 309
			0.92 -- 309
		}, { -- 309
			0.58, -- 310
			0.18, -- 310
			0.72, -- 310
			0.38, -- 310
			0.5, -- 310
			0.55 -- 310
		}} -- 310
		do -- 310
			local ci = 0 -- 312
			while ci < dmg and ci < 4 do -- 312
				local c0 = cracks[ci + 1] -- 313
				nvg.BeginPath() -- 314
				nvg.MoveTo( -- 315
					left + w * c0[1], -- 315
					Y(top + h * c0[2]) -- 315
				) -- 315
				nvg.LineTo( -- 316
					left + w * c0[3], -- 316
					Y(top + h * c0[4]) -- 316
				) -- 316
				nvg.LineTo( -- 317
					left + w * c0[5], -- 317
					Y(top + h * c0[6]) -- 317
				) -- 317
				nvg.StrokeColor(____exports.rgb(____exports.C.deep, 0.8)) -- 318
				nvg.StrokeWidth(1.6) -- 318
				nvg.Stroke() -- 318
				ci = ci + 1 -- 312
			end -- 312
		end -- 312
		if dmg >= 2 then -- 312
			nvg.BeginPath() -- 322
			nvg.MoveTo( -- 323
				left + w - 2, -- 323
				Y(top + 2) -- 323
			) -- 323
			nvg.LineTo( -- 323
				left + w * 0.62, -- 323
				Y(top + 2) -- 323
			) -- 323
			nvg.LineTo( -- 324
				left + w - 2, -- 324
				Y(top + h * 0.42) -- 324
			) -- 324
			nvg.ClosePath() -- 325
			nvg.FillColor(____exports.mix(____exports.C.sandL, ____exports.C.paper, 0.75)) -- 325
			nvg.Fill() -- 325
			nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.55)) -- 326
			nvg.StrokeWidth(1.2) -- 326
			nvg.Stroke() -- 326
		end -- 326
		if dmg >= 3 then -- 326
			nvg.BeginPath() -- 329
			nvg.MoveTo( -- 330
				left + 2, -- 330
				Y(top + h - 2) -- 330
			) -- 330
			nvg.LineTo( -- 330
				left + w * 0.3, -- 330
				Y(top + h - 2) -- 330
			) -- 330
			nvg.LineTo( -- 331
				left + 2, -- 331
				Y(top + h * 0.62) -- 331
			) -- 331
			nvg.ClosePath() -- 332
			nvg.FillColor(____exports.mix(____exports.C.sandL, ____exports.C.paper, 0.75)) -- 332
			nvg.Fill() -- 332
			nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.55)) -- 333
			nvg.StrokeWidth(1.2) -- 333
			nvg.Stroke() -- 333
		end -- 333
	end -- 333
	local t = E.t == nil and 0 or E.t -- 338
	for ____, w in ipairs(E.worms) do -- 339
		do -- 339
			if #w.cells == 0 then -- 339
				goto __continue59 -- 340
			end -- 340
			local kk = w.k == nil and 1 or w.k -- 341
			local pts = {} -- 342
			for ____, c in ipairs(w.cells) do -- 343
				pts[#pts + 1] = {x = ____exports.FX + (c.ox + (c.cx - c.ox) * kk) * ____exports.CELL + ____exports.CELL / 2, y = ____exports.FY + (c.oy + (c.cy - c.oy) * kk) * ____exports.CELL + ____exports.CELL / 2} -- 344
			end -- 344
			if #pts > 1 then -- 344
				nvg.BeginPath() -- 350
				nvg.MoveTo( -- 350
					pts[1].x, -- 350
					Y(pts[1].y) -- 350
				) -- 350
				do -- 350
					local i = 1 -- 351
					while i < #pts do -- 351
						nvg.LineTo( -- 351
							pts[i + 1].x, -- 351
							Y(pts[i + 1].y) -- 351
						) -- 351
						i = i + 1 -- 351
					end -- 351
				end -- 351
				nvg.StrokeColor(____exports.rgb(____exports.C.deep, 0.42)) -- 352
				nvg.StrokeWidth(____exports.CELL * 0.4) -- 352
				nvg.Stroke() -- 352
				nvg.BeginPath() -- 353
				nvg.MoveTo( -- 353
					pts[1].x, -- 353
					Y(pts[1].y) -- 353
				) -- 353
				do -- 353
					local i = 1 -- 354
					while i < #pts do -- 354
						nvg.LineTo( -- 354
							pts[i + 1].x, -- 354
							Y(pts[i + 1].y) -- 354
						) -- 354
						i = i + 1 -- 354
					end -- 354
				end -- 354
				nvg.StrokeColor(____exports.rgb(____exports.C.paper2, 0.18)) -- 355
				nvg.StrokeWidth(____exports.CELL * 0.13) -- 355
				nvg.Stroke() -- 355
			end -- 355
			do -- 355
				local i = #pts - 1 -- 357
				while i >= 0 do -- 357
					local p = pts[i + 1] -- 358
					local head = i == 0 -- 359
					local wob = math.sin(t * 7 - i * 0.9) * (head and 1.6 or 1.1) -- 360
					local yy = p.y + wob -- 361
					nvg.BeginPath() -- 363
					nvg.RoundedRect( -- 363
						p.x - 7, -- 363
						Y(yy + 7.5), -- 363
						14, -- 363
						15, -- 363
						3 -- 363
					) -- 363
					nvg.FillColor(head and ____exports.mix(____exports.C.deep, ____exports.C.verm, 0.18) or ____exports.C.deep) -- 364
					nvg.Fill() -- 364
					nvg.BeginPath() -- 365
					nvg.RoundedRect( -- 365
						p.x - 7, -- 365
						Y(yy + 7.5), -- 365
						14, -- 365
						15, -- 365
						3 -- 365
					) -- 365
					nvg.StrokeColor(____exports.C.ink) -- 366
					nvg.StrokeWidth(1.5) -- 366
					nvg.Stroke() -- 366
					nvg.BeginPath() -- 368
					nvg.MoveTo( -- 368
						p.x - 6, -- 368
						Y(yy - 2) -- 368
					) -- 368
					nvg.LineTo( -- 368
						p.x + 6, -- 368
						Y(yy - 2) -- 368
					) -- 368
					nvg.StrokeColor(____exports.rgb(____exports.C.paper2, 0.22)) -- 369
					nvg.StrokeWidth(1.2) -- 369
					nvg.Stroke() -- 369
					if head then -- 369
						nvg.BeginPath() -- 372
						nvg.Rect( -- 372
							p.x - 7.5, -- 372
							Y(yy - 6), -- 372
							15, -- 372
							4 -- 372
						) -- 372
						nvg.FillColor(____exports.C.verm) -- 373
						nvg.Fill() -- 373
						nvg.BeginPath() -- 374
						nvg.MoveTo( -- 374
							p.x + 6, -- 374
							Y(yy - 5.5) -- 374
						) -- 374
						nvg.LineTo( -- 374
							p.x + 12, -- 374
							Y(yy - 3) -- 374
						) -- 374
						nvg.StrokeColor(____exports.C.verm) -- 375
						nvg.StrokeWidth(1.8) -- 375
						nvg.Stroke() -- 375
						nvg.BeginPath() -- 376
						nvg.MoveTo( -- 376
							p.x + 6, -- 376
							Y(yy - 5.5) -- 376
						) -- 376
						nvg.LineTo( -- 376
							p.x + 11, -- 376
							Y(yy - 8) -- 376
						) -- 376
						nvg.StrokeColor(____exports.C.verm) -- 377
						nvg.StrokeWidth(1.4) -- 377
						nvg.Stroke() -- 377
					end -- 377
					i = i - 1 -- 357
				end -- 357
			end -- 357
		end -- 357
		::__continue59:: -- 357
	end -- 357
	local ax = E.archerX -- 383
	local ay = ____exports.WALL_Y + ____exports.BWALK / 2 -- 383
	local R = 12 -- 383
	nvg.BeginPath() -- 384
	nvg.Ellipse( -- 384
		ax, -- 384
		Y(ay + R * 0.72), -- 384
		R * 0.86, -- 384
		R * 0.32 -- 384
	) -- 384
	nvg.FillColor(____exports.rgb(____exports.C.deep, 0.2)) -- 385
	nvg.Fill() -- 385
	nvg.BeginPath() -- 386
	nvg.Circle( -- 386
		ax, -- 386
		Y(ay), -- 386
		R -- 386
	) -- 386
	nvg.FillColor(____exports.C.paper2) -- 386
	nvg.Fill() -- 386
	nvg.BeginPath() -- 387
	nvg.Circle( -- 387
		ax, -- 387
		Y(ay), -- 387
		R -- 387
	) -- 387
	nvg.StrokeColor(____exports.C.ink) -- 387
	nvg.StrokeWidth(2.4) -- 387
	nvg.Stroke() -- 387
	if E.buff.shield > 0 then -- 387
		local pulse = 0.5 + 0.5 * math.sin(t * 4.2) -- 390
		local R2 = 23 + pulse * 1.5 -- 391
		nvg.BeginPath() -- 393
		nvg.Arc( -- 393
			ax, -- 393
			Y(ay), -- 393
			R2, -- 393
			0, -- 393
			math.pi, -- 393
			"CW" -- 393
		) -- 393
		nvg.LineTo( -- 394
			ax - R2, -- 394
			Y(ay) -- 394
		) -- 394
		nvg.ClosePath() -- 394
		nvg.FillColor(____exports.rgb(____exports.C.shield, 0.1 + 0.05 * pulse)) -- 395
		nvg.Fill() -- 395
		nvg.BeginPath() -- 396
		nvg.Arc( -- 396
			ax, -- 396
			Y(ay), -- 396
			R2, -- 396
			0, -- 396
			math.pi, -- 396
			"CW" -- 396
		) -- 396
		nvg.StrokeColor(____exports.rgb(____exports.C.shield, 0.65 + 0.25 * pulse)) -- 397
		nvg.StrokeWidth(2.6) -- 397
		nvg.Stroke() -- 397
		nvg.BeginPath() -- 399
		nvg.MoveTo( -- 399
			ax - R2, -- 399
			Y(ay) -- 399
		) -- 399
		nvg.LineTo( -- 399
			ax + R2, -- 399
			Y(ay) -- 399
		) -- 399
		nvg.StrokeColor(____exports.rgb(____exports.C.shield, 0.75)) -- 400
		nvg.StrokeWidth(2.4) -- 400
		nvg.Stroke() -- 400
		local n2 = math.min(5, E.buff.shield) -- 402
		do -- 402
			local i = 0 -- 403
			while i < n2 do -- 403
				local ang2 = math.pi * (0.18 + 0.64 * (i + 0.5) / n2) -- 404
				local px2 = ax + math.cos(ang2) * (R2 + 4) -- 405
				local py2 = Y(ay) + math.sin(ang2) * (R2 + 4) -- 405
				nvg.BeginPath() -- 406
				nvg.Rect(px2 - 2.5, py2 - 2.5, 5, 5) -- 406
				nvg.FillColor(____exports.rgb(____exports.C.shield, 0.85)) -- 407
				nvg.Fill() -- 407
				nvg.BeginPath() -- 408
				nvg.Rect(px2 - 2.5, py2 - 2.5, 5, 5) -- 408
				nvg.StrokeColor(____exports.rgb(____exports.C.ink, 0.7)) -- 409
				nvg.StrokeWidth(1) -- 409
				nvg.Stroke() -- 409
				i = i + 1 -- 403
			end -- 403
		end -- 403
	end -- 403
	nvg.BeginPath() -- 414
	nvg.Arc( -- 414
		ax, -- 414
		Y(ay), -- 414
		R - 3, -- 414
		-math.pi / 2 - 1.1, -- 414
		-math.pi / 2 + 1.1, -- 414
		"CCW" -- 414
	) -- 414
	nvg.StrokeColor(____exports.C.deep) -- 415
	nvg.StrokeWidth(2.2) -- 415
	nvg.Stroke() -- 415
	for ____, a in ipairs(E.arrows) do -- 417
		nvg.BeginPath() -- 418
		nvg.MoveTo( -- 418
			a.x + (a.vx == nil and 0 or a.vx) * 0.01, -- 418
			Y(a.y - 16) -- 418
		) -- 418
		nvg.LineTo( -- 418
			a.x, -- 418
			Y(a.y + 2) -- 418
		) -- 418
		nvg.StrokeColor(____exports.C.ink) -- 419
		nvg.StrokeWidth(2.2) -- 419
		nvg.Stroke() -- 419
		nvg.BeginPath() -- 420
		nvg.Circle( -- 420
			a.x, -- 420
			Y(a.y + 2), -- 420
			1.8 -- 420
		) -- 420
		nvg.FillColor(____exports.C.verm) -- 420
		nvg.Fill() -- 420
	end -- 420
	for ____, b in ipairs(E.bullets) do -- 422
		nvg.BeginPath() -- 423
		nvg.Circle( -- 423
			b.x, -- 423
			Y(b.y), -- 423
			3.4 -- 423
		) -- 423
		nvg.FillColor(____exports.C.deep) -- 423
		nvg.Fill() -- 423
		nvg.BeginPath() -- 424
		nvg.Circle( -- 424
			b.x, -- 424
			Y(b.y), -- 424
			3.4 -- 424
		) -- 424
		nvg.StrokeColor(____exports.C.verm) -- 424
		nvg.StrokeWidth(1.4) -- 424
		nvg.Stroke() -- 424
	end -- 424
	for ____, g in ipairs(E.siege) do -- 426
		local gx = ____exports.FX + g.c * ____exports.CELL + ____exports.CELL / 2 -- 427
		local jitter = g.hit > 0 and math.sin(g.hit * 60) * 2.4 or 0 -- 428
		local gy = ____exports.WALL_Y - 4 + jitter -- 429
		nvg.BeginPath() -- 431
		nvg.Ellipse( -- 431
			gx, -- 431
			Y(____exports.WALL_Y - 1), -- 431
			9, -- 431
			3.2 -- 431
		) -- 431
		nvg.FillColor(____exports.rgb(____exports.C.deep, 0.22)) -- 432
		nvg.Fill() -- 432
		nvg.BeginPath() -- 434
		nvg.RoundedRect( -- 434
			gx - 6.5, -- 434
			Y(gy + 6), -- 434
			13, -- 434
			14, -- 434
			3 -- 434
		) -- 434
		nvg.FillColor(____exports.C.deep) -- 435
		nvg.Fill() -- 435
		nvg.BeginPath() -- 436
		nvg.RoundedRect( -- 436
			gx - 6.5, -- 436
			Y(gy + 6), -- 436
			13, -- 436
			14, -- 436
			3 -- 436
		) -- 436
		nvg.StrokeColor(____exports.C.ink) -- 437
		nvg.StrokeWidth(1.5) -- 437
		nvg.Stroke() -- 437
		nvg.BeginPath() -- 439
		nvg.Rect( -- 439
			gx - 7, -- 439
			Y(gy - 4), -- 439
			14, -- 439
			4 -- 439
		) -- 439
		nvg.FillColor(____exports.C.verm) -- 439
		nvg.Fill() -- 439
		local armY = g.hit > 0 and gy - 2 or gy - 12 -- 441
		nvg.BeginPath() -- 442
		nvg.MoveTo( -- 442
			gx + 5, -- 442
			Y(gy - 4) -- 442
		) -- 442
		nvg.LineTo( -- 442
			gx + 11, -- 442
			Y(armY) -- 442
		) -- 442
		nvg.StrokeColor(____exports.C.deep) -- 443
		nvg.StrokeWidth(2) -- 443
		nvg.Stroke() -- 443
		nvg.BeginPath() -- 444
		nvg.Rect( -- 444
			gx + 8, -- 444
			Y(armY + 5), -- 444
			7, -- 444
			5 -- 444
		) -- 444
		nvg.FillColor(____exports.C.ink) -- 445
		nvg.Fill() -- 445
	end -- 445
	for ____, sp in ipairs(E.sappers) do -- 448
		local x = ____exports.FX + sp.c * ____exports.CELL + ____exports.CELL / 2 -- 449
		nvg.BeginPath() -- 450
		nvg.Rect( -- 450
			x - 4.5, -- 450
			Y(sp.y + 6), -- 450
			9, -- 450
			13 -- 450
		) -- 450
		nvg.FillColor(____exports.C.deep) -- 450
		nvg.Fill() -- 450
		nvg.BeginPath() -- 451
		nvg.MoveTo( -- 451
			x - 8, -- 451
			Y(sp.y - 9) -- 451
		) -- 451
		nvg.LineTo( -- 451
			x, -- 451
			Y(sp.y - 16) -- 451
		) -- 451
		nvg.LineTo( -- 451
			x + 8, -- 451
			Y(sp.y - 9) -- 451
		) -- 451
		nvg.ClosePath() -- 452
		nvg.FillColor(____exports.mix(____exports.C.sandD, ____exports.C.deep, 0.35)) -- 452
		nvg.Fill() -- 452
		nvg.BeginPath() -- 453
		nvg.Circle( -- 453
			x + 11, -- 453
			Y(sp.y - 18), -- 453
			3.2 -- 453
		) -- 453
		nvg.FillColor(____exports.C.ember) -- 453
		nvg.Fill() -- 453
	end -- 453
	for ____, it in ipairs(E.items) do -- 455
		do -- 455
			local img = ITEM_IMG[it.kind] -- 456
			if img == nil then -- 456
				goto __continue83 -- 457
			end -- 457
			local pulse = 1 + math.sin((E.t == nil and 0 or E.t) * 8) * 0.06 -- 458
			local s0 = 23.8 * pulse -- 459
			local px = it.x - s0 / 2 -- 460
			local py = Y(it.y + s0 / 2) -- 460
			nvg.Save() -- 462
			nvg.Translate(0, py + s0) -- 463
			nvg.Scale(1, -1) -- 464
			nvg.BeginPath() -- 465
			nvg.Rect(px, 0, s0, s0) -- 465
			nvg.FillPaint(nvg.ImagePattern( -- 466
				px, -- 466
				0, -- 466
				s0, -- 466
				s0, -- 466
				0, -- 466
				img, -- 466
				1 -- 466
			)) -- 466
			nvg.Fill() -- 467
			nvg.Restore() -- 468
		end -- 468
		::__continue83:: -- 468
	end -- 468
end -- 468
function drawFx(fx) -- 473
	for ____, f in ipairs(fx) do -- 474
		local k = clamp(f.age / f.life, 0, 1) -- 475
		local a = 1 - k -- 476
		local big = f.t == "又来" or f.t == "筑垒" or f.t == "破" or f.t == "中" -- 477
		local col = f.t == "盾" and ____exports.C.gold or ((f.t == "破" or f.t == "中") and ____exports.C.verm or ____exports.C.ink) -- 478
		local r0 = (big and 10 or 6) + k * (big and 26 or 16) -- 479
		nvg.BeginPath() -- 481
		nvg.Circle( -- 481
			f.x, -- 481
			Y(f.y), -- 481
			r0 -- 481
		) -- 481
		nvg.StrokeColor(____exports.rgb(col, 0.75 * a)) -- 482
		nvg.StrokeWidth(big and 3 or 2) -- 482
		nvg.Stroke() -- 482
		do -- 482
			local i = 0 -- 484
			while i < 4 do -- 484
				local ang = math.pi / 4 + i * math.pi / 2 -- 485
				local r1 = r0 * 0.5 -- 486
				local r2 = r0 * (1.05 + k * 0.25) -- 486
				nvg.BeginPath() -- 487
				nvg.MoveTo( -- 488
					f.x + math.cos(ang) * r1, -- 488
					Y(f.y - math.sin(ang) * r1) -- 488
				) -- 488
				nvg.LineTo( -- 489
					f.x + math.cos(ang) * r2, -- 489
					Y(f.y - math.sin(ang) * r2) -- 489
				) -- 489
				nvg.StrokeColor(____exports.rgb(col, 0.85 * a)) -- 490
				nvg.StrokeWidth(2) -- 490
				nvg.Stroke() -- 490
				i = i + 1 -- 484
			end -- 484
		end -- 484
		if k < 0.5 then -- 484
			nvg.BeginPath() -- 494
			nvg.Circle( -- 494
				f.x, -- 494
				Y(f.y), -- 494
				(big and 5 or 3.5) * (1 - k * 2) -- 494
			) -- 494
			nvg.FillColor(____exports.rgb(col, a)) -- 495
			nvg.Fill() -- 495
		end -- 495
	end -- 495
end -- 495
function imgAt(img, x, y, w, h, a) -- 512
	if a == nil then -- 512
		a = 1 -- 512
	end -- 512
	local py = Y(y + h) -- 513
	nvg.Save() -- 514
	nvg.Translate(0, py + h) -- 515
	nvg.Scale(1, -1) -- 516
	nvg.BeginPath() -- 517
	nvg.Rect(x, 0, w, h) -- 517
	nvg.FillPaint(nvg.ImagePattern( -- 518
		x, -- 518
		0, -- 518
		w, -- 518
		h, -- 518
		0, -- 518
		img, -- 518
		a -- 518
	)) -- 518
	nvg.Fill() -- 519
	nvg.Restore() -- 520
end -- 520
function drawBuffChips(buff) -- 523
	local shown = 0 -- 524
	for ____, k in ipairs({"atk", "spd", "range", "shield"}) do -- 525
		do -- 525
			local n = buff[k] -- 526
			if n <= 0 then -- 526
				goto __continue98 -- 527
			end -- 527
			local arr = BUFF_IMG[k] -- 528
			local ____temp_0 -- 529
			if arr == nil then -- 529
				____temp_0 = nil -- 529
			else -- 529
				____temp_0 = arr[math.min(5, n)] -- 529
			end -- 529
			local img = ____temp_0 -- 529
			if img ~= nil then -- 529
				imgAt( -- 531
					img, -- 531
					____exports.BUFF_X + shown * 58, -- 531
					____exports.BUFF_Y, -- 531
					____exports.BUFF_W, -- 531
					____exports.BUFF_H -- 531
				) -- 531
			end -- 531
			shown = shown + 1 -- 533
		end -- 533
		::__continue98:: -- 533
	end -- 533
end -- 533
function drawBanner(trans) -- 543
	if trans == nil then -- 543
		return -- 544
	end -- 544
	local T2 = trans.t -- 545
	local inA = clamp((T2 - 0.1) / 0.3, 0, 1) -- 546
	local outA = T2 > 1.4 and clamp((1.8 - T2) / 0.4, 0, 1) or 1 -- 547
	local a = inA * outA -- 548
	if a <= 0.01 then -- 548
		return -- 549
	end -- 549
	local rise = (1 - inA) * 26 -- 550
	nvg.BeginPath() -- 552
	nvg.Rect( -- 552
		____exports.PLAY.x, -- 552
		Y(____exports.PLAY.y + ____exports.PLAY.h), -- 552
		____exports.PLAY.w, -- 552
		____exports.PLAY.h -- 552
	) -- 552
	nvg.FillColor(____exports.rgb(____exports.C.paper, 0.55 * a)) -- 553
	nvg.Fill() -- 553
	local img = BANNER_IMG[math.min(2, trans.next) + 1] -- 554
	if img == nil then -- 554
		return -- 555
	end -- 555
	local bw = 460 -- 556
	local bh = 96 -- 556
	local bx = ____exports.PLAY.x + (____exports.PLAY.w - bw) / 2 -- 557
	local by = ____exports.PLAY.y + ____exports.PLAY.h * 0.52 - bh / 2 + rise -- 558
	imgAt( -- 559
		img, -- 559
		bx, -- 559
		by, -- 559
		bw, -- 559
		bh, -- 559
		a -- 559
	) -- 559
end -- 559
nvg = require("nvg") -- 11
____exports.W = 1280 -- 13
____exports.H = 800 -- 13
____exports.HDR_T = 18 -- 15
____exports.HDR_B = 68 -- 15
____exports.HDR_CY = ____exports.HDR_T + 25 -- 15
____exports.PLAY = {x = 112, y = 86, w = 1056, h = 560} -- 16
____exports.PW = ____exports.PLAY.x + ____exports.PLAY.w -- 17
____exports.BAND = {y = 660} -- 18
____exports.CELL = 24 -- 19
____exports.COLS = 30 -- 19
____exports.ROWS = 19 -- 19
____exports.FW = ____exports.COLS * ____exports.CELL -- 20
____exports.FH = ____exports.ROWS * ____exports.CELL -- 20
____exports.LW = 26 -- 21
____exports.BW = 58 -- 21
____exports.BWALK = 28 -- 21
____exports.FX = ____exports.PLAY.x + math.floor((____exports.PLAY.w - ____exports.FW) / 2 + 0.5) -- 22
____exports.PLAT = ____exports.PLAY.y + ____exports.PLAY.h -- 23
____exports.FY = ____exports.PLAT - ____exports.BW - ____exports.FH -- 24
____exports.WALL_Y = ____exports.FY + ____exports.FH -- 25
____exports.C = { -- 27
	paper = Color(237, 227, 200, 255), -- 28
	paper2 = Color(243, 234, 211, 255), -- 29
	sand = Color(212, 203, 171, 255), -- 30
	sandL = Color(227, 218, 186, 255), -- 31
	sandD = Color(197, 188, 156, 255), -- 32
	seam = Color(168, 159, 127, 255), -- 33
	ink = Color(36, 73, 70, 255), -- 34
	deep = Color(23, 51, 48, 255), -- 35
	verm = Color(163, 59, 42, 255), -- 36
	gold = Color(176, 138, 66, 255), -- 37
	ember = Color(236, 168, 84, 255), -- 38
	shield = Color(72, 112, 78, 255), -- 39
	page = Color(216, 208, 188, 255) -- 40
} -- 40
clamp = function(v, a, b) return v < a and a or (v > b and b or v) end -- 43
____exports.rgb = function(c, a) -- 44
	if a == nil then -- 44
		a = 1 -- 44
	end -- 44
	return Color( -- 44
		c.r, -- 44
		c.g, -- 44
		c.b, -- 44
		math.floor(clamp(a, 0, 1) * 255 + 0.5) -- 44
	) -- 44
end -- 44
____exports.mix = function(a, b, t) return Color( -- 45
	math.floor(a.r + (b.r - a.r) * t + 0.5), -- 46
	math.floor(a.g + (b.g - a.g) * t + 0.5), -- 46
	math.floor(a.b + (b.b - a.b) * t + 0.5), -- 46
	255 -- 46
) end -- 46
Y = function(v) return ____exports.H - v end -- 47
function ____exports.createL5View(parent, getEnts) -- 81
	local state = { -- 82
		trans = nil, -- 82
		hp = 24, -- 82
		hpMax = 24, -- 82
		hearts = 5, -- 82
		wave = 0, -- 82
		waveTotal = 3, -- 82
		remain = 30, -- 82
		total = 30 -- 82
	} -- 82
	local node = Node() -- 83
	node.size = Size(____exports.W, ____exports.H) -- 84
	node.anchor = Vec2(0, 0) -- 85
	node.position = Vec2(0, 0) -- 86
	node:addTo(parent) -- 87
	node:onRender(function() -- 88
		nvg.ApplyTransform(node) -- 89
		drawAll( -- 90
			state, -- 90
			getEnts and getEnts() or nil -- 90
		) -- 90
	end) -- 88
	return {node = node, state = state} -- 92
end -- 81
local function drawPatches() -- 137
	nvg.BeginPath() -- 138
	nvg.Rect( -- 138
		790, -- 138
		Y(48), -- 138
		136, -- 138
		22 -- 138
	) -- 138
	nvg.FillColor(____exports.C.paper) -- 138
	nvg.Fill() -- 138
	nvg.BeginPath() -- 139
	nvg.Rect( -- 139
		930, -- 139
		Y(48), -- 139
		160, -- 139
		22 -- 139
	) -- 139
	nvg.FillColor(____exports.C.paper) -- 139
	nvg.Fill() -- 139
end -- 137
ITEM_IMG = { -- 270
	atk = nvg.CreateImage(41, 41, "Image/StartUI/ent_item_atk.png"), -- 271
	spd = nvg.CreateImage(41, 41, "Image/StartUI/ent_item_spd.png"), -- 272
	range = nvg.CreateImage(41, 41, "Image/StartUI/ent_item_range.png"), -- 273
	shield = nvg.CreateImage(41, 41, "Image/StartUI/ent_item_shield.png") -- 274
} -- 274
____exports.BUFF_X = ____exports.PLAY.x + 14 -- 500
____exports.BUFF_Y = ____exports.PLAY.y + 16 -- 500
____exports.BUFF_W = 52 -- 500
____exports.BUFF_H = 24 -- 500
BUFF_IMG = {} -- 502
for ____, k in ipairs({"atk", "spd", "range", "shield"}) do -- 503
	local arr = {} -- 504
	do -- 504
		local n = 1 -- 505
		while n <= 5 do -- 505
			arr[#arr + 1] = nvg.CreateImage( -- 506
				math.floor(____exports.BUFF_W * 1.72 + 0.5), -- 506
				math.floor(____exports.BUFF_H * 1.72 + 0.5), -- 506
				((("Image/StartUI/ent_buff_" .. k) .. "_") .. tostring(n)) .. ".png" -- 507
			) -- 507
			n = n + 1 -- 505
		end -- 505
	end -- 505
	BUFF_IMG[k] = arr -- 509
end -- 509
BANNER_IMG = { -- 538
	nvg.CreateImage( -- 539
		math.floor(460 * 1.72 + 0.5), -- 539
		math.floor(96 * 1.72 + 0.5), -- 539
		"Image/StartUI/ent_banner0.png" -- 539
	), -- 539
	nvg.CreateImage( -- 540
		math.floor(460 * 1.72 + 0.5), -- 540
		math.floor(96 * 1.72 + 0.5), -- 540
		"Image/StartUI/ent_banner1.png" -- 540
	), -- 540
	nvg.CreateImage( -- 541
		math.floor(460 * 1.72 + 0.5), -- 541
		math.floor(96 * 1.72 + 0.5), -- 541
		"Image/StartUI/ent_banner2.png" -- 541
	) -- 541
} -- 541
return ____exports -- 541