--!strict

-- Splits text into Unicode grapheme clusters.
-- Combining marks stay attached to the previous base character.
-- Multi-character glyphs such as "ДЖ" remain valid strings with more than one cluster.

local COMBINING_RANGES = {
	{ 0x0300, 0x036F },
	{ 0x1AB0, 0x1AFF },
	{ 0x1DC0, 0x1DFF },
	{ 0x20D0, 0x20FF },
	{ 0xFE20, 0xFE2F },
}

local function isCombiningMark(codepoint: number): boolean
	for _, range in COMBINING_RANGES do
		if codepoint >= range[1] and codepoint <= range[2] then
			return true
		end
	end
	return false
end

local Grapheme = {}

function Grapheme.clusters(text: string): { string }
	local clusters: { string } = {}
	local current: string = ""

	for _, codepoint in utf8.codes(text) do
		local char = utf8.char(codepoint) :: string
		if current ~= "" and isCombiningMark(codepoint) then
			current = current .. char
		else
			if current ~= "" then
				table.insert(clusters, current)
			end
			current = char
		end
	end

	if current ~= "" then
		table.insert(clusters, current)
	end

	return clusters
end

function Grapheme.count(text: string): number
	return #Grapheme.clusters(text)
end

function Grapheme.isValidGlyph(text: string): boolean
	if type(text) ~= "string" or text == "" then
		return false
	end

	local length = utf8.len(text)
	if length == nil or length == 0 then
		return false
	end

	return Grapheme.count(text) >= 1
end

function Grapheme.isMultiCharacter(text: string): boolean
	return Grapheme.isValidGlyph(text) and (utf8.len(text) :: number) > 1
end

return table.freeze(Grapheme)
