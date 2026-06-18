-- This one is counter intuitive and purely for theory/practice. Lowkey useless since Luau tables are already hashmaps by default
local HM = {}
HM.__index = HM

export type HashMap<T, V> = {
	_size: number,
	_table : {[T] : V},
}

function HM.new(size)
	local t = {}
	for i = 1, size do
		t[i] = {}
	end
	
	return setmetatable({
		_size = size,
		_count = 0,
		_table = t
	}, HM)
end

local function _hash(self, key : string) : number
	if typeof(key) ~= "string" then error("HashMap only accepts strings as keys") end
	
	local total = 0
	for i = 1, #key do
		local byte = string.byte(key, i)
		total += byte
	end
	
	return (total % self._size) + 1
end

function HM:set(key, value) : ()
	local index = _hash(self, key)
	local bucket = self._table[index]
	for _, pair in bucket do
		if pair.key == key then
			pair.value = value
			return
		end
	end
	
	self._table[key] = value
	self._count += 1
end

function HM:get<T, V>(key) : {[T]:V}?
	local index = _hash(self, key)
	local bucket = self._table[index]
	for _, pair in bucket do
		if pair.key == key then
			return pair.value
		end
	end
	return nil
end

return HM