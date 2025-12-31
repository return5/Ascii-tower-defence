--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

require('libs.ncurses.sluacurses')

local setmetatable <const> = setmetatable

local getch <const> = getch
local endwin <const> = endwin
local initscr <const> = initscr
local noecho <const> = noecho
local clear <const> = clear
local refresh <const> = refresh
local curs_set <const> = curs_set
local mousemask <const> = mousemask
local cbreak <const> = cbreak
local keypad <const> = keypad
local ALL_MOUSE_EVENTS <const> = ALL_MOUSE_EVENTS
local BUTTON1_CLICKED <const> = BUTTON1_CLICKED
local doupdate <const> = doupdate
local wnoutrefresh <const> = wnoutrefresh
local ERR <const> = ERR
local wprintw <const> = wprintw
local nodelay <const> = nodelay
local mouseinterval <const> = mouseinterval
local mvwprintw <const> = mvprintw

local GlobalWindow <const> = {}
GlobalWindow.__index = GlobalWindow

_ENV = GlobalWindow

local colorPairs <const> = {}

local colorPairI = 1

local COLORS <const> = {
	RED = COLOR_RED,
	BLACK = COLOR_BLACK,
	GREEN = COLOR_GREEN,
	MAGENTA = COLOR_MAGENTA,
	YELLOW = COLOR_YELLOW,
	BLUE = COLOR_BLUE,
	CYAN = COLOR_CYAN,
	WHITE = COLOR_WHITE
}

function GlobalWindow:mvprintw(x,y,str)
	mvwprintw(x,y,str)
	return self
end


function GlobalWindow:mouseInterval(interval)
	mouseinterval(interval)
	return self
end

function GlobalWindow:nodelay()
	nodelay()
	return self
end

function GlobalWindow:wprintw(x,y)
	wprintw(x,y)
	return self
end

function GlobalWindow:doupdate()
	doupdate()
	return self
end

function GlobalWindow:wRefresh(windowIndex)
	wnoutrefresh(windowIndex)
	return self
end

function GlobalWindow:getMouseXY()
	local x <const>, y <const> = getMouseXY()
	return x,y
end

function GlobalWindow:cursSet(attr)
	curs_set(attr)
	return self
end

function GlobalWindow:checkIfLeftClick(bstate)
	return bstate == BUTTON1_CLICKED
end

function GlobalWindow:initPair(pairName,foreground,background)
	colorPairs[pairName] = colorPairI
	init_pair(colorPairI,foreground,background)
	colorPairI = colorPairI + 1
	return self
end

function GlobalWindow:startColor()
	start_color()
	return self
end

function GlobalWindow:initscr()
	initscr()
	return self
end

function GlobalWindow:cbreak()
	cbreak()
	return self
end

function GlobalWindow:noecho()
	noecho()
	return self
end

function GlobalWindow:refresh()
	refresh()
	return self
end

function GlobalWindow:clear()
	clear()
	return self
end

function GlobalWindow:keypad(attr)
	keypad(attr)
	return self
end

function GlobalWindow:getERR()
	return ERR
end

function GlobalWindow:colorSet(colorName)
	color_set(colorPairs[colorName])
	return self
end

function GlobalWindow:initColor(color,r,g,b)
	init_color(color,r,g,b)
	return self
end

function GlobalWindow:colorPair(colorPair)
	COLOR_PAIR(colorPair)
	return self
end

function GlobalWindow:mouseMask(event)
	mousemask(event)
	return self
end

function GlobalWindow:getAllMouseEvents()
	return ALL_MOUSE_EVENTS
end

function GlobalWindow:getButton1Clicked()
	return BUTTON1_CLICKED
end

function GlobalWindow:getCh()
	local x,y,bstate = getch()
	return x,y,bstate
end

function GlobalWindow:endWin()
	endwin()
	return self
end

function GlobalWindow:getColorPair(colorPair)
	return colorPairs[colorPair]
end

function GlobalWindow:getColor(colorName)
	return COLORS[colorName]
end

function GlobalWindow:new()
	return setmetatable({},self)
end

return GlobalWindow
