--[[
	ASCII tower defence is a simple twoer defence game using ASCII characters, written in lua, and running in terminal using ncruses. IT is licenced under the GNU AGPL license only. no later versions of the license are valid unless otherwise specified.
	copyright <2025> by return5

    This program is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, version 3 of the License only.
    This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU General Public License along with this program. If not, see <https://www.gnu.org/licenses/>.

]]--

local TowerButtonFactory <const> = require('factory.TowerButtonFactory')
local WindowFactory <const> = require('factory.WindowFactory')
local StateFactory <const> = require('factory.StateFactory')
local MapFactory <const> = require('factory.MapFactory')
local Clickables <const> = require('model.collections.Clickables')
local PlayerInfo <const> = require('model.info.PlayerInfo')
local BaseFactory <const> = require('factory.BaseFactory')
local EnemyCollectionFactory <const> = require('factory.EnemyCollectionFactory')
local Timer <const> = require('model.Timer')
local BFS <const> = require('pathfinding.BFS')

local function loop(windows,states,towerButtons,map,towers,playerInfo,enemyInfo,base,enemies,goal)
	local currentState = states.normal
	local timer <const> = Timer:new()
	local play = true
	repeat
		local dt <const> = timer:getDt()
		towers:print()
		towers:wnoutrefresh()
		currentState,play = currentState:gameLoop(enemies,base,windows,enemyInfo,towers,playerInfo,map,states,towerButtons,goal,dt)
		windows.global:doupdate()
	until not play
end

local function main()
	math.randomseed(os.time())
	local windows <const> = WindowFactory.generateWindows()
	local states <const> = StateFactory.generateStates()
	local towerButtons <const> = TowerButtonFactory.generateTowerButtons(windows.button)
	local map <const> = MapFactory.generateMap()
	local towers <const> = Clickables:new()
	local playerInfo <const> = PlayerInfo:new(250)
	local enemyInfo <const> = EnemyCollectionFactory.generateEnemyInfo()
	local enemies <const> = EnemyCollectionFactory.generateEnemiesCollection(enemyInfo)
	local base <const> = BaseFactory.generateBase()
	local goal <const> = {x = base.x + 1,y = base.y + 1}
	local path <const> = BFS.bfs(map.map,{x = 1,y = 1},goal)
	BFS.currentPath = path
	windows.global:clear():noecho():cbreak():nodelay():keypad(1):mouseMask(windows.global:getAllMouseEvents()):cursSet(0):refresh()
	windows.play:refresh()
	windows.info:refresh()
	windows.button:refresh()
	towerButtons:print()
	towerButtons:refresh()
	base:print()
	loop(windows,states,towerButtons,map,towers,playerInfo,enemyInfo,base,enemies,goal)
	windows.global:endWin()
end

main()

