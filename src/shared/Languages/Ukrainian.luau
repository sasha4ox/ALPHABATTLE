--!strict

local GameTypes = require(script.Parent.Parent.Types.GameTypes)

-- Ukrainian language-pack foundations. Letter names and phonetic sounds are stored separately.
-- Glyphs are strings so a letter or grapheme unit can contain several code points.

local LANGUAGE_ID = "uk"

local function audioRefs(letterKey: string, words: { string }): GameTypes.LetterAudioRefs
	local exampleAudio: { [string]: string } = {}
	for _, word in words do
		exampleAudio[word] = string.format("assets/sounds/uk/words/%s", word)
	end

	return table.freeze({
		letterName = string.format("assets/sounds/uk/letters/%s/name", letterKey),
		letterSound = string.format("assets/sounds/uk/letters/%s/sound", letterKey),
		exampleWords = table.freeze(exampleAudio),
	})
end

local function example(word: string, meaning: string): GameTypes.ExampleWord
	return table.freeze({
		word = word,
		meaning = meaning,
	})
end

local function letter(
	key: string,
	uppercase: string,
	lowercase: string,
	letterName: string,
	ipa: string,
	phonetic: string,
	firstWord: string,
	firstMeaning: string,
	secondWord: string,
	secondMeaning: string
): GameTypes.LetterDefinition
	local words = { firstWord, secondWord }
	return table.freeze({
		key = key,
		languageId = LANGUAGE_ID,
		localizedName = letterName,
		letterName = letterName,
		sound = table.freeze({
			ipa = ipa,
			phonetic = phonetic,
		}),
		forms = table.freeze({
			uppercase = uppercase,
			lowercase = lowercase,
		}),
		exampleWords = table.freeze({
			example(firstWord, firstMeaning),
			example(secondWord, secondMeaning),
		}),
		audio = audioRefs(key, words),
	})
end

local Ukrainian: GameTypes.LanguagePack = {
	id = LANGUAGE_ID,
	displayName = "Ukrainian",
	nativeName = "Українська",
	letters = {
		letter("А", "А", "а", "а", "ɑ", "а", "абетка", "alphabet", "ананас", "pineapple"),
		letter("Б", "Б", "б", "бе", "bɛ", "бе", "бабуся", "grandmother", "банан", "banana"),
		letter("В", "В", "в", "ве", "wɛ", "ве", "вода", "water", "вовк", "wolf"),
		letter("Г", "Г", "г", "ге", "ɦɛ", "ге", "гора", "mountain", "гриб", "mushroom"),
		letter("Ґ", "Ґ", "ґ", "ґе", "ɡɛ", "ґе", "ґудзик", "button", "ґава", "crow"),
		letter("Д", "Д", "д", "де", "dɛ", "де", "дім", "house", "дерево", "tree"),
		letter("Е", "Е", "е", "е", "ɛ", "е", "екран", "screen", "ему", "emu"),
		letter("Є", "Є", "є", "є", "jɛ", "є", "єнот", "raccoon", "єдиноріг", "unicorn"),
		letter("Ж", "Ж", "ж", "же", "ʒɛ", "же", "жаба", "frog", "жук", "beetle"),
		letter("З", "З", "з", "зе", "zɛ", "зе", "заєць", "hare", "зірка", "star"),
		letter("И", "И", "и", "и", "ɪ", "и", "сир", "cheese", "вишня", "cherry"),
		letter("І", "І", "і", "і", "i", "і", "іграшка", "toy", "іскра", "spark"),
		letter("Ї", "Ї", "ї", "ї", "ji", "ї", "їжак", "hedgehog", "їжа", "food"),
		letter("Й", "Й", "й", "йот", "jɔt", "й", "йогурт", "yogurt", "йорж", "ruffe"),
		letter("К", "К", "к", "ка", "kɑ", "ка", "кіт", "cat", "книга", "book"),
		letter("Л", "Л", "л", "ел", "ɛl", "ел", "лев", "lion", "лимон", "lemon"),
		letter("М", "М", "м", "ем", "ɛm", "ем", "мама", "mom", "молоко", "milk"),
		letter("Н", "Н", "н", "ен", "ɛn", "ен", "ніс", "nose", "носоріг", "rhinoceros"),
		letter("О", "О", "о", "о", "ɔ", "о", "озеро", "lake", "олень", "deer"),
		letter("П", "П", "п", "пе", "pɛ", "пе", "пес", "dog", "півень", "rooster"),
		letter("Р", "Р", "р", "ер", "ɛr", "ер", "риба", "fish", "рука", "hand"),
		letter("С", "С", "с", "ес", "ɛs", "ес", "сонце", "sun", "слон", "elephant"),
		letter("Т", "Т", "т", "те", "tɛ", "те", "тато", "dad", "тигр", "tiger"),
		letter("У", "У", "у", "у", "u", "у", "урок", "lesson", "учитель", "teacher"),
		letter("Ф", "Ф", "ф", "еф", "ɛf", "еф", "футбол", "football", "фіалка", "violet"),
		letter("Х", "Х", "х", "ха", "xɑ", "ха", "хліб", "bread", "хмара", "cloud"),
		letter("Ц", "Ц", "ц", "це", "t͡sɛ", "це", "цукерка", "candy", "цибуля", "onion"),
		letter("Ч", "Ч", "ч", "че", "t͡ʃɛ", "че", "чай", "tea", "черепаха", "turtle"),
		letter("Ш", "Ш", "ш", "ша", "ʃɑ", "ша", "школа", "school", "шапка", "hat"),
		letter("Щ", "Щ", "щ", "ща", "ʃt͡ʃɑ", "ща", "щука", "pike", "щастя", "happiness"),
		letter("Ь", "Ь", "ь", "м'який знак", "ʲ", "ь", "кінь", "horse", "день", "day"),
		letter("Ю", "Ю", "ю", "ю", "ju", "ю", "юла", "spinning top", "юшка", "fish soup"),
		letter("Я", "Я", "я", "я", "jɑ", "я", "яблуко", "apple", "ялинка", "Christmas tree"),
	},
	-- Digraphs are multi-character graphemes. They are language data, not combat characters.
	graphemeUnits = {
		letter("ДЖ", "ДЖ", "дж", "дж", "d͡ʒ", "дж", "джміль", "bumblebee", "джерело", "spring"),
		letter("ДЗ", "ДЗ", "дз", "дз", "d͡z", "дз", "дзвін", "bell", "дзеркало", "mirror"),
	},
}

return table.freeze(Ukrainian)
