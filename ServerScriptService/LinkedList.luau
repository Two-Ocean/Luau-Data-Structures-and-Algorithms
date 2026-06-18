local LinkedList = {}
LinkedList.__index = LinkedList

function LinkedList.new()
	return setmetatable({
		_first = nil,
		_size = 0,
		_last = nil
	}, LinkedList)
end

function LinkedList:push(val)
	self._first = {
		value = val,
		next = self._first
	}
	if self._last == nil then
		self._last = self._first
	end
	
	self._size += 1
end

function LinkedList:pop(val)
	if self:isEmpty() then return end
	
	local curr = self._first
	
	self._first = self._first.next
	self._size -= 1
	
	if self:isEmpty() then
		self._last = nil
	end
	
	return curr.value
end

function LinkedList:enqueue(val)
	local newNode = {
		value = val,
		next = nil
	}
	
	if self:isEmpty() then
		self._first = newNode
		self._last = self._first
	else
		self._last.next = newNode
		self._last = self._last.next
	end
	self._size += 1
end

function LinkedList:dequeue()
	self:pop()
end

function LinkedList:print()
	local current = self._first
	while current ~= nil do
		print(current.value)
		current = current.next
	end
end

function LinkedList:size()
	return self._size
end

function LinkedList:isEmpty()
	return self._size == 0
end

function LinkedList:contains(val)
	local current = self._first
	while current ~= nil do
		if current.value == val then
			return true
		end
		current = current.next
	end
	return false
end

function LinkedList:peek()
	if not self:isEmpty() then return self._first.value end 
end

return LinkedList