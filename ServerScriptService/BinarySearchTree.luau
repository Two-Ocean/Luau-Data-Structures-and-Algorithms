local BST = {}
BST.__index = BST

export type Node<T> = {
	value: T,
	left: Node<T>?,
	right: Node<T>?
}

type BST<T>  = {
	root: Node<T>?,
}

function BST.new(comparator)
	return setmetatable({
		root = nil,
		_comparator = comparator
	}, BST)
end

function BST:insert(val) : ()
	if not self.root then
		self.root = {
			value = val,
			left = nil,
			right = nil
		}
		return
	end
	local current = self.root	

	while true do
		local cmp = self._comparator(val, current.value)
		if cmp == 0 then return end
		if cmp == -1 then
			if not current.left then
				current.left = {
					value = val,
					left = nil,
					right = nil
				}
				return
			else
				current = current.left
			end
		else
			if not current.right then
				current.right = {
					value = val,
					left = nil,
					right = nil
				}
				return
			else
				current = current.right
			end
		end
		
	end
end

function BST:contains(val) : boolean	
	if not self.root then return false end
	local current = self.root
	while true do
		local cmp = self._comparator(val, current.value)
		if cmp == 0 then return true end 
		if cmp == -1 then
			if not current.left then
				return false
			else
				current = current.left
			end
		elseif cmp == 1 then
			if not current.right then
				return false
			else
				current = current.right
			end
		end
	end
end

function BST:min() : number?
	if not self.root then return nil end
	local current = self.root
	while current.left do
		current = current.left
	end
	return current.value
end

function BST:max() : number?
	if not self.root then return nil end
	local current = self.root
	while current.right do
		current = current.right
	end
	return current.value
end

local function traverseInOrder<T>(node: Node<T>?) : ()
	if node == nil then
		return
	end
	
	traverseInOrder(node.left)
	print(`{node.value}, `)
	traverseInOrder(node.right)
end

function BST:print() : ()
	traverseInOrder(self.root)
end

function BST:deleteValue(val) : ()
	self.root = self:delete(self.root, val)
end

local function findMin(node)
	while node.left do
		node = node.left
	end
	return node.value
end

function BST:delete<T>(node, val) : Node<T>?
	if not node then return end
	
	local cmp = self._comparator(val, node.value)
	
	if cmp == -1 then
		node.left = self:delete(node.left, val)
		return node
	elseif cmp == 1 then
		node.right = self:delete(node.right, val)
		return node
	else
		if not node.left then
			return node.right
		elseif not node.right then
			return node.left
		else
			local temp = findMin(node.right)
			node.value = temp
			node.right = self:delete(node.right, temp)
			return node
		end
	end
end

return BST