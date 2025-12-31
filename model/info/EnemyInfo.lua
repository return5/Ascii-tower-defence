--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local setmetatable <const> = setmetatable

local exp <const> = math.exp

local EnemyInfo <const> = {}
EnemyInfo.__index = EnemyInfo

_ENV = EnemyInfo

function EnemyInfo:updateTime(dt)
	self.totalTime = self.totalTime + dt
	self.timeSinceLastCreated = self.timeSinceLastCreated + dt
	return self
end

function EnemyInfo:newEnemy()
	self.total = self.total - 1
	self.current = self.current + 1
	self.timeSinceLastCreated = 0
	return self
end

function EnemyInfo:removeEnemy()
	self.current = self.current - 1
	return self
end

function EnemyInfo:canMakeEnemy()
	return self:checkEnoughTimeHasPassed() and self.total > 0
end

--as time increases, the time between enemy creation should decrease. longer the game goes, the faster the rate of enemy generation
local function getCreationTime(time)
	return 3 * exp(-0.06*(time-10))
end

function EnemyInfo:checkTimeAfter20Seconds()
	return self.timeSinceLastCreated > getCreationTime(self.totalTime)
end

function EnemyInfo:checkTimeForFirst20Seconds()
	if self.totalTime < 10 then return false end
	if self.totalTime >= 10 then
		self.checkEnoughTimeHasPassed = self.checkTimeAfter20Seconds
	end
end

function EnemyInfo:new(total)
	return setmetatable({current = 0,total = total,timeSinceLastCreated = 0,totalTime = 0,checkEnoughTimeHasPassed = EnemyInfo.checkTimeForFirst20Seconds},self)
end

return EnemyInfo
