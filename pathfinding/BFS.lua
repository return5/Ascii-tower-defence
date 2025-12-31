--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local insert <const> = table.insert

local BFS <const> = {}
BFS.__index = BFS

_ENV = BFS

BFS.currentPath = {}

local function isWalkable(grid,pos)
	return pos.x >= 1 and pos.x <= #grid[1] and pos.y >= 1 and pos.y <= #grid and grid[pos.y][pos.x] == 0
end

local function getValue(table,y,x)
	if not table[y] then return nil end
	return table[y][x]
end

local function reconstructPath(parent,goal)
	local path <const> = {}
	local current = goal
	while current do
		insert(path,1,current)
		current = getValue(parent,current.y,current.x)
	end
	return path
end

local function checkIfGoal(current,goal)
	return current.x == goal.x and current.y == goal.y
end

local function getNeighbors(current)
	return {
		{x = current.x + 1 ,y = current.y},
		{x = current.x - 1, y = current.y},
		{x = current.x,y = current.y - 1},
		{x = current.x,y = current.y + 1}
	}
end

local function isVisited(visited,neighbor)
	return visited[neighbor.y] and visited[neighbor.y][neighbor.x]
end

local function createSubTableIfNotExists(table,index)
	if not table[index] then table[index] = {} end
end

local function visit(visited,parent,queue,neighbor,current)
	createSubTableIfNotExists(visited,neighbor.y)
	visited[neighbor.y][neighbor.x] = true
	queue[#queue + 1] = neighbor
	createSubTableIfNotExists(parent,neighbor.y)
	parent[neighbor.y][neighbor.x] = current
end

local function setCurrentPath(path)
	local currentPath <const> = {}
	for i=1,#path - 1,1 do
		local current <const> = path[i]
		createSubTableIfNotExists(currentPath,current.y)
		currentPath[current.y][current.x] = path[i + 1]
	end
	return currentPath
end

function BFS.bfs(grid,start,goal)
	local queue <const> = {start}
	local visited <const> = {[start.y] = {[start.x] = true}}
	local parent <const> = {[start.y] = {[start.x] = nil}}
	local head = 1
	while head <= #queue do
		local current <const> = queue[head]
		head = head + 1
		if checkIfGoal(current,goal) then
			local path <const> = reconstructPath(parent,goal)
			return setCurrentPath(path)
		end
		local neighbors <const> = getNeighbors(current)
		for i=1,#neighbors,1 do
			if isWalkable(grid,neighbors[i]) and not isVisited(visited,neighbors[i]) then
				visit(visited,parent,queue,neighbors[i],current)
			end
		end
	end
	return false
end

return BFS
