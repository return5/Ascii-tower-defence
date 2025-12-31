--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Entity <const> = require('model.entity.Entity')
local BFS <const> = require('pathfinding.BFS')

local ceil <const> = math.ceil
local setmetatable <const> = setmetatable

local Enemy = {}
Enemy.__index = Enemy

_ENV = Enemy

function Enemy:applyDamage(damage)
	self.health = self.health - damage
	return self
end

function Enemy:checkLocation(loc)
	return self.printX == loc.x + 1 and self.printY == loc.y + 1
end

function Enemy:moveX(newX,dt)
	local xDir <const> = self.printX < newX and 1 or -1
	self.x = self.x + xDir * self.speed * dt
	self.prevX = self.printX
	self.prevY = self.printY
	self.printX = ceil(self.x)
	return self
end

function Enemy:moveY(newY,dt)
	local yDir <const> = self.printY < newY and 1 or -1
	self.y = self.y + yDir * self.speed * dt
	self.prevY = self.printY
	self.prevX = self.printX
	self.printY = ceil(self.y)
	return self
end

function Enemy:update(dt)
	local newPath <const> = self.path[self.printY][self.printX]
	if self.printX ~= newPath.x then return self:moveX(newPath.x,dt) end
	if self.printY ~= newPath.y then return self:moveY(newPath.y,dt) end
	return self
end

function Enemy:isAlive()
	return self.health > 0
end

function Enemy:updatePath(map,goal)
	self.path =	BFS.bfs(map,{x = self.printX,y = self.printY},goal)
	return self
end

function Enemy:new(x,y,icon,damage,speed,score,money,health)
	local enemy = setmetatable(Entity:new(x,y,icon), self)
	enemy.speed = speed
	enemy.printX = x
	enemy.printY = y
	enemy.prevX = x
	enemy.prevY = y
	enemy.damage = damage
	enemy.path = BFS.currentPath
	enemy.health = health
	enemy.score = score
	enemy.money = money
	return enemy
end

return Enemy
