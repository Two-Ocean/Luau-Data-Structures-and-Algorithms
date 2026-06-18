local Trie = {}
Trie.__index = Trie

type Trie = {
	_root: {[string]: TrieNode}
}

type TrieNode = {
	isEnd : boolean,
	children : {[string]: TrieNode}
}

function Trie.new() : Trie
	return setmetatable({
		_root = {isEnd = false, children = {}}
	}, Trie)
end

function Trie:insert(str: string) : ()
	local node = self._root
	for i = 1, #str do
		local char = str:sub(i, i)
		if not node.children[char] then
			node.children[char] = { isEnd = false, children = {} }
		end
		node = node.children[char]
	end
	node.isEnd = true
end

function Trie:search(word : string) : boolean
	--Walk character by character like insert
	--If any character is missing, return false
	--At the end, check isEnd
	local node = self._root
	for i = 1, #word do
		local char = word:sub(i, i)
		if not node.children[char] then
			return false
		end
		node = node.children[char]
	end
	return node.isEnd
end

function Trie:startsWith(prefix :string) : boolean
	--Almost identical to search
	--The only difference is you don't check isEnd at the end — just reaching the last character is enough
	local node = self._root
	for i = 1, #prefix do
		local char = prefix:sub(i, i)
		if not node.children[char] then
			return false
		end
		node = node.children[char]
	end
	return true
end

local function dfs(node, word, results)
	if node.isEnd then
		table.insert(results, word)
	end

	for char, child in node.children do
		dfs(child, word .. char, results)
	end
end

function Trie:autocomplete(prefix : string) : {string}
	if not self:startsWith(prefix) then
		return {}
	end
	local node = self._root
	for i = 1, #prefix do
		local char = prefix:sub(i, i)
		node = node.children[char]
	end
	local results = {}
	dfs(node, prefix, results)
	return results
end

return Trie
