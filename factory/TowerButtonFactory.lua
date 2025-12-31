--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local TowerButton <const> = require('model.ncurses.button.TowerButton')
local Clickables <const> = require('model.collections.Clickables')
local BoxedWindow <const> = require('model.ncurses.window.BoxedWindow')

local TowerButtonFactory <const> = {}
TowerButtonFactory.__index = TowerButtonFactory

_ENV = TowerButtonFactory

local towerChars <const> = {{"@","#","$"},{"&","H","P"}}

local buttonHeight <const> = 3
local buttonWidth <const> = 3

function TowerButtonFactory.generateTower(char,startX,startY,clickables)
	local clickable <const> = TowerButton:new(char,startX,startY,buttonHeight,buttonWidth)
	clickables:add(clickable)
	return TowerButtonFactory
end

function TowerButtonFactory.generateTowerButtons(buttonWindow)
	local clickables <const> = Clickables:new()
	local horizontalSpacing <const> = (buttonWindow.width - (#towerChars[1] * buttonWidth)) / (#towerChars[1] + 1)
	local verticalSpacing <const> = (buttonWindow.height - (#towerChars * buttonHeight)) / (#towerChars + 1)
	local startY = verticalSpacing + 1
	for y=1,#towerChars,1 do
		local startX = buttonWindow.startX + horizontalSpacing
		for x=1,#towerChars[y],1 do
			TowerButtonFactory.generateTower(towerChars[y][x],startX,startY,clickables)
			startX = startX + horizontalSpacing + #towerChars[y]
		end
		startY = startY + verticalSpacing + #towerChars
	end
	return clickables
end

return TowerButtonFactory

