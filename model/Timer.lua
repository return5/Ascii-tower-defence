--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local setmetatable <const> = setmetatable
require('libs.ncurses.sluacurses')

local getTime <const> = getTime

local Timer <const> = {}
Timer.__index = Timer

_ENV = Timer

function Timer:diff(sec, nsec)
	return (sec - self.sec) + ((nsec - self.nsec) / 1000000000)
end

function Timer:getDt()
	local nowSec <const>, nowNsec <const> = getTime()
	local dt <const> = self:diff(nowSec,nowNsec)
	self.sec = nowSec
	self.nsec = nowNsec
	return dt
end

function Timer:new()
	local nowSec <const>, nowNsec <const> = getTime()
	return setmetatable({sec = nowSec,nsec = nowNsec},self)
end


return Timer
