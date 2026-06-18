-- DEPENDENCIES
local linky = require(script.Parent.LinkedList)
local Heap = require(script.Parent.Heap)
local BST = require(script.Parent.BinarySearchTree)
local Trie = require(script.Parent.Trie)

--//LINKED LIST
local test = linky.new()
test:push(2)
test:push(1)
test:push(3)
test:push(4)

test:print()

test:enqueue(5)
print("hi")
test:print()


--//BINARY SEARCH TREE
local bst = BST.new(function(a, b)
	if a < b then return -1
	elseif a > b then return 1
	else return 0
	end
end)

bst:insert(10)
bst:insert(6)
bst:insert(14)
bst:insert(3)
bst:insert(8)
bst:print()           -- should print 3, 6, 8, 10, 14
print(bst:contains(6))  -- true
print(bst:contains(5))  -- false
bst:deleteValue(6)
bst:print()           -- should print 3, 8, 10, 14

--//MIN HEAPS
local heap = Heap.new(function(a, b) return a < b end)
heap:insert(9)
heap:insert(3)
heap:insert(6)
heap:insert(1)
heap:insert(5)

print(heap)
print(heap:_extractMin())  -- should be 1
print(heap:_extractMin())  -- should be 3
print(heap:_extractMin())  -- should be 5

--//TRIE
local trie = Trie.new()

trie:insert("cat")
trie:insert("car")
trie:insert("card")
trie:insert("care")
trie:insert("dog")

print(trie:autocomplete("car")) -- returns {"car", "card", "care"}