--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

require('libs.ncurses.sluacurses')

local mvwprintw <const> = mvwprintw
local wrefresh <const> = wrefresh
local wclear <const> = wclear
local wattron <const> = wattron
local wattroff <const> = wattroff
local newwin <const> = newwin
local wgetch <const> = wgetch
local mvwin <const> = mvwin
local wnoutrefresh <const> = wnoutrefresh
local wprintw <const> = wprintw
local wenclose <const> = wenclose
local BUTTON1_CLICKED <const> = BUTTON1_CLICKED
local delwin <const> = delwin
local movewin <const> = movewin
local werase <const> = werase
local wborder <const> = wborder
local wmove <const> = wmove
local touchwin <const> = touchwin
local getbegyx <const> = getbegyx
local borderclear <const> = borderclear

local setmetatable <const> = setmetatable

local Window <const> = {}
Window.__index = Window

_ENV = Window

function Window:touchwin()
	touchwin(self._windowIndex)
	return self
end

function Window:move(x,y)
	wmove(self._windowIndex,x,y)
	return self
end

function Window:mvwprintw(x,y,text)
	mvwprintw(self._windowIndex,y,x,text)
end

function Window:moveWindow()
	werase(self._windowIndex)
	movewin(self._windowIndex,self.startX,self.startY)
	return self
end

function Window:delwin()
	delwin(self._windowIndex)
	return self
end

function Window:checkIfButton1(bstate)
	return bstate == BUTTON1_CLICKED
end

function Window:wnoutrefresh()
	wnoutrefresh(self._windowIndex)
	return self
end

function Window:mvwin(x,y)
	mvwin(self._windowIndex,y,x)
	return self
end

function Window:wprintw(text)
	wprintw(self._windowIndex,text)
	return self
end

function Window:refresh()
	wrefresh(self._windowIndex)
	return self
end

function Window:clear()
	wclear(self._windowIndex)
	return self
end

function Window:attrOn(attr)
	wattron(attr)
	return self
end

function Window:attrOff(attr)
	wattroff(attr)
	return self
end

function Window:wgetch()
	return wgetch(self._windowIndex)
end

function Window:isClicked(x,y)
	return wenclose(self._windowIndex,x,y)
end

function Window:wborder()
	wborder(self._windowIndex);
	return self
end

function Window:newwin(height,width,startX,startY)
	return newwin(height,width,startY,startX)
end

function Window:getbegyx()
	local y <const>, x <const> = getbegyx(self._windowIndex)
	return y,x
end

function Window:borderclear()
	borderclear(self._windowIndex);
	self:wnoutrefresh()
	return self
end

--origin is only needed if child is derived or sub window; otherwise can be left nil.
function Window:new(height,width,startX,startY,origin)
	return setmetatable({height = height, width = width, startY = startY, startX = startX,_windowIndex = self:newwin(height,width,startX,startY,origin)},Window)
end

return Window
