--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Collection <const> = require('model.collections.Collection')
local EnemyFactory <const> = require('factory.EnemyFactory')

local setmetatable <const> = setmetatable
local remove <const> = table.remove

local Enemies <const> = {}
Enemies.__index = Enemies
setmetatable(Enemies,Collection)

_ENV = Enemies

function Enemies:print(window)
	for i=1,#self.collection,1 do
		local enemy <const> = self.collection[i]
		window:mvwprintw(enemy.prevX,enemy.prevY," ")
		window:mvwprintw(enemy.printX,enemy.printY,enemy.icon)
	end
	window:wnoutrefresh()
	return self
end

function Enemies:checkIfDead(enemyInfo,window)
	for i=#self.collection,1,-1 do
		local enemy <const> = self.collection[i]
		if not enemy:isAlive() then
			window:mvwprintw(enemy.printX,enemy.printY," ")
			remove(self.collection,i)
			enemyInfo:removeEnemy()
		end
	end
	window:wnoutrefresh()
	return self
end

function Enemies:generateEnemy(dt)
	self.enemyInfo:updateTime(dt)
	local enemy <const> = EnemyFactory.generateEnemy(self.enemyInfo)
	if enemy then
		self.enemyInfo:newEnemy()
		self:add(enemy)
	end
	return self
end

function Enemies:newPath(map,goal)
	for i=1,#self.collection,1 do
		local enemy <const> = self.collection[i]
		enemy:updatePath(map,goal)
	end
	return self
end

function Enemies:update(dt)
	for i=1,#self.collection,1 do
		local enemy <const> = self.collection[i]
		enemy:update(dt)
	end
	return self
end

function Enemies:checkIfReachedBase(base,window,enemyInfo)
	for i=#self.collection,1,-1 do
		local enemy <const> = self.collection[i]
		if enemy:checkLocation(base) then
			window:mvwprintw(enemy.printX,enemy.printY," ")
			base:damageHealth(enemy.damage)
			remove(self.collection,i)
			enemyInfo:removeEnemy()
		end
	end
	window:wnoutrefresh()
	return self
end

function Enemies:new(enemyInfo)
	local enemies <const> = setmetatable(Collection:new(),self)
	enemies.enemyInfo = enemyInfo
	return enemies
end

return Enemies
