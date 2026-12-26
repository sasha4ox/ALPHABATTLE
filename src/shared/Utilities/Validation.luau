--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)

local Validation = {}

function Validation.result(errors: { string }): GameTypes.ValidationResult
	return table.freeze({
		ok = #errors == 0,
		errors = table.freeze(errors),
	})
end

function Validation.add(errors: { string }, message: string)
	table.insert(errors, message)
end

function Validation.isNonEmptyString(value: any): boolean
	return type(value) == "string" and value ~= ""
end

function Validation.isPositiveNumber(value: any): boolean
	return type(value) == "number" and value > 0 and value == value
end

function Validation.isNonNegativeNumber(value: any): boolean
	return type(value) == "number" and value >= 0 and value == value
end

function Validation.requireField(errors: { string }, owner: string, fieldName: string, value: any)
	if value == nil then
		Validation.add(errors, string.format("%s is missing required field '%s'.", owner, fieldName))
	end
end

function Validation.setFromList(values: { string }): { [string]: boolean }
	local set: { [string]: boolean } = {}
	for _, value in values do
		set[value] = true
	end
	return set
end

function Validation.frozenValues(map: any): { string }
	local values = {}
	for _, value in map do
		if type(value) == "string" then
			table.insert(values, value)
		end
	end
	table.sort(values)
	return values
end

return table.freeze(Validation)
