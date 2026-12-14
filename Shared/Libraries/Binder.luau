const CollectionService = game:GetService("CollectionService")

local Binder = {}
Binder.__index = Binder

-- ignoreList: optional table of Instances.
-- Tagged instance under any of them is not bound until moved elsewhere.
function Binder.new(tag, class, ignoreList)
	assert(ignoreList == nil or type(ignoreList) == "table", "ignoreList must be a table")

	const self = setmetatable({
		class = class;
		tag = tag;
		objects = {};
		pending = {}; -- [instance] = AncestryChanged connection
		ignoreList = ignoreList or {};
		bound = false;
		onlyBindDescendantsOf = nil;
		debugMode = false;
	}, Binder)
	self.evInstanceAdded = CollectionService:GetInstanceAddedSignal(self.tag)
	self.evInstanceRemoved = CollectionService:GetInstanceRemovedSignal(self.tag)
	self.instanceAddedConn = nil
	self.instanceRemovedConn = nil

	return self
end

function Binder:__tostring()
	return ("<Binder %q>"):format(self.tag)
end

function Binder:print(...)
	if self.debugMode then
		print(tostring(self), ...)
	end
end

function Binder:warn(...)
	if self.debugMode then
		warn(tostring(self), ...)
	end
end

function Binder:Bind()
	assert(not self.bound)
	self.bound = true
	-- Connect
	self.instanceAddedConn = self.evInstanceAdded:Connect(function (...) return self:onInstanceAdded(...) end)
	self.instanceRemovedConn = self.evInstanceRemoved:Connect(function (...) return self:onInstanceRemoved(...) end)
	-- Construct
	for _, object in pairs(CollectionService:GetTagged(self.tag)) do
		self:onInstanceAdded(object)
	end
	self:print("Is binding")
end

function Binder:Unbind()
	assert(self.bound)
	self.bound = false
	-- Disconnect
	self.instanceAddedConn:Disconnect()
	self.instanceAddedConn = nil
	self.instanceRemovedConn:Disconnect()
	self.instanceRemovedConn = nil
	-- Stop waiting
	for instance in pairs(self.pending) do
		self:stopWaiting(instance)
	end
	-- Deconstruct
	for instance in pairs(self.objects) do
		self:onInstanceRemoved(instance)
	end
	self:print("Has unbound")
end

function Binder:Destroy()
	if self.bound then
		self:Unbind()
	end
end

function Binder:getObject(instance)
	return self.objects[instance]
end

function Binder:setObject(instance, object)
	assert(not self.objects[instance])
	self.objects[instance] = object
end

function Binder:shouldBind(instance)
	return not self.onlyBindDescendantsOf or instance:IsDescendantOf(self.onlyBindDescendantsOf)
end

-- True if instance is child or descendant of any ignoreList entry.
-- Entry itself does not count.
function Binder:isIgnored(instance)
	for _, ignored in ipairs(self.ignoreList) do
		if instance:IsDescendantOf(ignored) then
			return true
		end
	end
	return false
end

function Binder:onBoundObject(instance, object)
	-- stub
end

function Binder:onUnbindingObject(instance, object)
	-- stub
end

function Binder:onInstanceUnbound(instance)
	-- stub
end

function Binder:newObject(instance)
	return self.class.new(instance)
end

function Binder:stopWaiting(instance)
	const conn = self.pending[instance]
	if conn then
		conn:Disconnect()
		self.pending[instance] = nil
	end
end

function Binder:waitForAncestry(instance)
	if self.pending[instance] then return end
	self.pending[instance] = instance.AncestryChanged:Connect(function ()
		-- Parent nil: destroyed or removed. Keep waiting.
		if instance.Parent == nil then return end
		-- Still under ignored tree or outside allowed tree. Keep waiting.
		if self:isIgnored(instance) or not self:shouldBind(instance) then return end
		-- Free to bind. Drop listener first.
		self:stopWaiting(instance)
		self:bindInstance(instance)
	end)
	self:print(instance:GetFullName(), "Waiting")
end

function Binder:bindInstance(instance)
	assert(not self:getObject(instance))
	const object = self:newObject(instance)
	self.objects[instance] = object
	self:print(instance:GetFullName(), "Bound")
	self:onBoundObject(instance, object)
end

function Binder:onInstanceAdded(instance)
	assert(typeof(instance) == "Instance")
	if not self.bound then return end
	assert(not self:getObject(instance))
	-- Ignore certain objects
	if not self:shouldBind(instance) then
		self:print(instance:GetFullName(), "Ignored")
		return
	end
	-- Under ignored tree. Wait for move.
	if self:isIgnored(instance) then
		self:waitForAncestry(instance)
		return
	end
	-- Construct
	self:bindInstance(instance)
end

function Binder:onInstanceRemoved(instance)
	-- Tag removed while pending. Drop listener.
	self:stopWaiting(instance)
	-- Deconstruct
	const object = self.objects[instance]
	if not object then return end
	self.objects[instance] = nil -- clear first
	self:onUnbindingObject(instance, object)

	if object.destroy then
		object:destroy()
	else
		object:Destroy()
	end

	self:print(instance:GetFullName(), "Unbound")
	self:onInstanceUnbound(instance)
end

return Binder