--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local setmetatable <const> = setmetatable

local PlayerInfo <const> = {}
PlayerInfo.__index = PlayerInfo

_ENV = PlayerInfo

function PlayerInfo:addRemoveMoney(val)
	self.money = self.money + val
	return self
end

function PlayerInfo:addRemoveScore(val)
	self.score = self.score + val
	return self
end

function PlayerInfo:addKill(val)
	self.kills = self.kills + val
	return self
end

function PlayerInfo:canAffordTower(val)
	return self.money >= val
end

function PlayerInfo:new(money)
	return setmetatable({kills = 0, money = money, score = 0},self)
end

return PlayerInfo
