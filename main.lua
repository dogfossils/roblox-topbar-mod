--[[
	topbar qol mod (hack!! roblox hacking BREAKS TOS WTF STOP.)
]]
--> FLAGS AND CONSTANTS
local DEFAULT_WAIT_TIME = 25
local DEFAULT_BACKGROUND_COLOR = Color3.fromRGB(18, 18, 21)
local DEFAULT_ICON_COLOR = Color3.fromRGB(247, 247, 248)
local UDIM_1_0 = UDim.new(1, 0)
local DEFAULT_ICON_TRANSPARENCY = 0

-- other/dynamic
local DEFAULT_BACKGROUND_TRANSPARENCY = 0.07999999821186066
local INTERNAL_KEY = '___qoltopbarmod'

--> SERVICES
local RunService = game:GetService('RunService')
local CoreGui = game:GetService('CoreGui')

--[[ lol ]] if RunService:IsStudio() then print('\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n') end

--> MAID
local _maidClass = {} do
	_maidClass.__index = _maidClass
	local destroyTypeCase = {
		RBXScriptConnection = function(task)
			return task.Disconnect
		end,
		Instance = function(task)
			return task.Destroy
		end,
		table = function(task)
			return task.Destroy or task.destroy or task.Disconnect
		end,
		['function'] = function(task)
			return task
		end,
	}
	local function destroytask(task)
		local type = typeof(task)
		local case = destroyTypeCase[type]
		if not case then return warn('no case', type) end
		local destroy = case(task)
		if not destroy then return warn('no destroy for', type) end
		destroy(task)
	end
	function _maidClass.new()
		local self = setmetatable({}, _maidClass)
		self.tasks = {}
		return self
	end
	function _maidClass:give(task)
		if not task then return end
		table.insert(self.tasks, task)
		return task
	end
	function _maidClass:has(task)
		for i, this in pairs(self.tasks) do
			if task == this then return true end
		end
		return false
	end
	function _maidClass:remove(key: any)
		local task = self.tasks[key]
		if task then
			self.tasks[key] = nil
			destroytask(task)
		end
	end
	function _maidClass:set(key: any, task)
		if not task then return end
		self:remove(key)
		self.tasks[key] = task
		return task
	end
	function _maidClass:destroy()
		local tasks = self.tasks
		for index, task in pairs(tasks) do
			if typeof(task) == 'RBXScriptConnection' then
				tasks[index] = nil
				task:Disconnect()
			end
		end
		local index, task = next(tasks)
		while task ~= nil do
			tasks[index] = nil
			destroytask(task)
			index, task = next(tasks)
		end
	end

end
if _G[INTERNAL_KEY] then
	pcall(function()
		_G[INTERNAL_KEY]:destroy()
	end)
	_G[INTERNAL_KEY] = nil
end

local maid = _maidClass.new()
_G[INTERNAL_KEY] = maid

--> REFERENCES
local topBarContainer = CoreGui:WaitForChild('TopBarApp', DEFAULT_WAIT_TIME)
local topBar = topBarContainer:WaitForChild('TopBarApp', DEFAULT_WAIT_TIME)

-- the roblox menu icon
local robloxMenuIcon = topBar:WaitForChild('MenuIconHolder', DEFAULT_WAIT_TIME):WaitForChild('TriggerPoint', DEFAULT_WAIT_TIME)
-- the unibar main container
local unibar = topBar:WaitForChild('UnibarLeftFrame', DEFAULT_WAIT_TIME):WaitForChild('UnibarMenu', DEFAULT_WAIT_TIME):WaitForChild('2', DEFAULT_WAIT_TIME)
-- the other roblox icons that sit beside the menu icon
local otherIcons = unibar:WaitForChild('3', DEFAULT_WAIT_TIME)
-- the roblox icon itself
local robloxIconButton = robloxMenuIcon:WaitForChild('IconHitArea', DEFAULT_WAIT_TIME)
local robloxIcon = robloxIconButton:WaitForChild('ScalingIcon', DEFAULT_WAIT_TIME) -- text label lol
-- frames with the black background
local backgroundItems = { robloxIconButton }
local iconItems = { robloxIcon }

DEFAULT_BACKGROUND_TRANSPARENCY = robloxIconButton.BackgroundTransparency
-- currently applied customs
local appliedBackgroundColor = nil
local appliedBackgroundTransparency = nil
local appliedBorderRadius = nil
local appliedIconColor = nil
local appliedIconTransparency = nil

local function updateBackgroundItems()
	local new = { robloxIconButton } -- top left item
	local newicons = { robloxIcon }

	table.insert(new, unibar:WaitForChild('2', DEFAULT_WAIT_TIME))

	local unibarstuff = unibar:WaitForChild('3', DEFAULT_WAIT_TIME) -- running out of names i guess
	for _, sub in pairs(unibarstuff:GetChildren()) do
		local a = sub:FindFirstChild('IntegrationIconFrame')
		if not a then continue end
		local icon = a:FindFirstChild('IntegrationIcon')
		if not icon then continue end
		
		if icon.ClassName == 'TextLabel' then
			table.insert(newicons, icon)
		else
			for _, child in pairs(icon:GetChildren()) do
				if child.ClassName == 'TextLabel' then
					table.insert(newicons, child)
				end
			end
		end
	end

	backgroundItems = new
	iconItems = newicons
end
updateBackgroundItems()

-- changes the background color of all the topbar icons
local function changeBackgroundColor(maybeNew: Color3?)
	appliedBackgroundColor = maybeNew
	maybeNew = maybeNew or DEFAULT_BACKGROUND_COLOR
	for _, frame in ipairs(backgroundItems) do
		frame.BackgroundColor3 = maybeNew
	end
end
-- changes the background transparency of all the topbar icons
local function changeBackgroundTransparency(maybeNew: number?)
	appliedBackgroundTransparency = maybeNew
	maybeNew = maybeNew or DEFAULT_BACKGROUND_TRANSPARENCY
	for _, frame in ipairs(backgroundItems) do
		frame.BackgroundTransparency = maybeNew
	end
end
-- changes the border radius of all the topbar icons
local function changeBackgronudBorderRadius(maybeNew: UDim?)
	appliedBorderRadius = maybeNew
	maybeNew = maybeNew or UDIM_1_0
	local uiCornerObjects = {} :: { UICorner }
	for _, frame in ipairs(backgroundItems) do
		local object = frame:FindFirstChildOfClass('UICorner')
		if object then
			table.insert(uiCornerObjects, object)
		end
	end
	for _, uiCorner in ipairs(uiCornerObjects) do
		uiCorner.CornerRadius = maybeNew
	end
end
-- changes the text color of all the topbar vector icons
local function changeIconColor(maybeNew: Color3?)
	appliedIconColor = maybeNew
	maybeNew = maybeNew or DEFAULT_ICON_COLOR
	print(iconItems)
	for _, icon in ipairs(iconItems) do
		icon.TextColor3 = maybeNew
	end
end
-- changes the transparency of all the topbar vector icons
local function changeIconTransparency(maybeNew: number?)
	appliedIconTransparency = maybeNew
	maybeNew = maybeNew or DEFAULT_ICON_TRANSPARENCY
	for _, icon in ipairs(iconItems) do
		icon.TextTransparency = maybeNew
	end
end

local propertyChangedCase = {
	BackgroundTransparency = function()
		if appliedBackgroundTransparency and robloxIconButton.BackgroundTransparency ~= appliedBackgroundTransparency then
			robloxIconButton.BackgroundTransparency = appliedBackgroundTransparency
		end
	end,
	BackgroundColor3 = function()
		if appliedBackgroundColor and robloxIconButton.BackgroundColor3 ~= appliedBackgroundColor then
			robloxIconButton.BackgroundColor3 = appliedBackgroundColor
		end
	end,
}

maid:set('changed', robloxIconButton.Changed:Connect(function(property: string)
	if propertyChangedCase[property] then
		propertyChangedCase[property]()
	end
end))

changeBackgroundColor(Color3.new(1, 0, 1))
changeBackgroundTransparency(.6)
changeBackgronudBorderRadius(UDim.new(.3, 0))
changeIconColor(Color3.fromRGB(0, 255, 128))
changeIconTransparency(0.42)