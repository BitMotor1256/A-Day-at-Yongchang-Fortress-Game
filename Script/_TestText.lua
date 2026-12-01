-- [ts]: _TestText.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 1
local Color = ____Dora.Color -- 1
local Director = ____Dora.Director -- 1
local Label = ____Dora.Label -- 1
local Node = ____Dora.Node -- 1
local Size = ____Dora.Size -- 1
local Vec2 = ____Dora.Vec2 -- 1
local F = "Font/SourceHanSerifSC-SemiBold.ttf" -- 3
function ____exports.testText() -- 5
	local root = Node() -- 6
	root.size = Size(1280, 804) -- 7
	root.anchor = Vec2(0.5, 0.5) -- 8
	root.position = Vec2(0, 0) -- 9
	root:addTo(Director.ui) -- 10
	local function mk(x, size, scale, txt) -- 12
		local lb = Label(((F .. ";") .. tostring(math.floor(size + 0.5))) .. ";true") -- 13
		lb.color = Color(36, 73, 70, 255) -- 14
		lb.anchor = Vec2(0.5, 1) -- 15
		lb.scaleX = scale -- 16
		lb.scaleY = scale -- 16
		lb.text = txt -- 17
		lb.position = Vec2(x, 330) -- 18
		lb:addTo(root) -- 19
	end -- 12
	mk(240, 220, 0.71, "140") -- 22
	mk(660, 220 * 1.42, 1, "140") -- 24
	mk(1080, 312, 1, "140") -- 26
end -- 5
return ____exports -- 5