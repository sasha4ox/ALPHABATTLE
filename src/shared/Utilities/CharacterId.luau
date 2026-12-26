--!strict

local GameConstants = require(script.Parent.Parent.Constants.GameConstants)

local CharacterId = {}

function CharacterId.format(languageId: string, key: string): string
	return languageId .. GameConstants.CharacterIdSeparator .. key
end

function CharacterId.parse(id: string): (string?, string?)
	if type(id) ~= "string" then
		return nil, nil
	end

	local separator = GameConstants.CharacterIdSeparator
	local separatorIndex = string.find(id, separator, 1, true)
	if separatorIndex == nil or separatorIndex == 1 or separatorIndex == #id then
		return nil, nil
	end

	local languageId = string.sub(id, 1, separatorIndex - 1)
	local key = string.sub(id, separatorIndex + 1)
	if languageId == "" or key == "" or string.find(key, separator, 1, true) ~= nil then
		return nil, nil
	end

	return languageId, key
end

function CharacterId.isValid(id: string): boolean
	local languageId, key = CharacterId.parse(id)
	return languageId ~= nil and key ~= nil
end

function CharacterId.languageOf(id: string): string?
	local languageId = CharacterId.parse(id)
	return languageId
end

return table.freeze(CharacterId)
