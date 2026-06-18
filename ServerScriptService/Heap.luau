local Heap = {}
Heap.__index = Heap

export type Heap<T> = {
	_comparator: (T, T) -> boolean,
	_heap : {T},
}

function Heap.new<T>(comparator: (T, T) -> boolean) : Heap<T>
	local self = setmetatable({}, Heap)
	
	self._comparator = comparator
	self._heap = {}
	
	return self
end

function Heap:insert(val)
	table.insert(self._heap, val)  -- add to end
	self:_bubbleUp(#self._heap)    -- pass the INDEX, not the value
end

function Heap:_bubbleUp(i) : ()
	-- i is the current index
	local parent = math.floor(i / 2)  -- find parent index
	if parent == 0 then return end  -- if no parent, we're done
	
	if self._comparator (self._heap[i], self._heap[parent]) then
		self._heap[i], self._heap[parent] = self._heap[parent], self._heap[i]
		self:_bubbleUp(parent)
	end
end

function Heap:_bubbleDown(i) : ()
	local left = i * 2
	local right = i * 2 + 1
	local smallest = i

	-- check if left child exists and is smaller
	if left<=#self._heap and self._comparator(self._heap[left],self._heap[smallest]) then
		smallest = left
	end
	-- check if right child exists and is smaller than current smallest
	if right<=#self._heap and self._comparator(self._heap[right],self._heap[smallest]) then
		smallest = right
	end
	-- if smallest ~= i, swap and recurse
	if smallest ~= i then
		self._heap[smallest], self._heap[i] = self._heap[i], self._heap[smallest]
		self:_bubbleDown(smallest)
	end
end

--	Save the root value to return
--	Move last element to root, remove last
--Bubble down from index 1

function Heap:_extractMin() : number
	if #self._heap == 0 then
		error("Heap is empty")
	end
	local min = self._heap[1]
	local last = self._heap[#self._heap]
	
	self._heap[1] = last
	table.remove(self._heap, #self._heap)
	self:_bubbleDown(1)
	return min
end

function Heap:size() : number
	return (#self._heap)
end

function Heap:peek<T>() : T
	return (self._heap[1])
end

return Heap