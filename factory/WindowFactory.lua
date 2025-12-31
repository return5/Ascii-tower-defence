--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local CharWindow <const> = require('model.ncurses.window.CharWindow')
local GlobalWindow <const> = require('model.ncurses.window.GlobalWindow')
local Config <const> = require('config.Config')
local BoxedWindow <const> = require('model.ncurses.window.BoxedWindow')
local InfoWindow <const> = require('model.ncurses.window.InfoWindow')

local ceil <const> = math.ceil

local WindowFactory <const> = {}
WindowFactory.__index = WindowFactory

_ENV = WindowFactory

function WindowFactory.generateCharWindow(height,width,startX,startY,char)
	return CharWindow:new(height,width,startX,startY,char)
end

function WindowFactory.generateGlobalWindow()
	local global <const> = GlobalWindow:new()
	global:initscr()
	return global
end

function WindowFactory.generateInfoWindow()
	local halfHeight <const> = ceil(Config.playHeight / 2)
	return InfoWindow:new(halfHeight,ceil(Config.playWidth / 3),Config.playWidth + 2,halfHeight)
end

function WindowFactory.generatePlayWindow()
	return BoxedWindow:new(Config.playHeight,Config.playWidth,0,0)
end

function WindowFactory.generateButtonWindow()
	return BoxedWindow:new(ceil(Config.playHeight / 2),ceil(Config.playWidth / 3),Config.playWidth + 2,0)
end

function WindowFactory.generateWindows()
	return {
		global = WindowFactory.generateGlobalWindow(),play = WindowFactory.generatePlayWindow(),
		info = WindowFactory.generateInfoWindow(), button = WindowFactory.generateButtonWindow()
	}
end

return WindowFactory
