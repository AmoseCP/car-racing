class_name GameText
extends RefCounted

const DEFAULT_LOCALE := "zh_CN"
const ENGLISH := "en"
const ENGLISH_TRANSLATION := preload("res://racing_prototype/localization/en.po")

static var locale := DEFAULT_LOCALE


static func set_language(value: String) -> void:
	locale = ENGLISH if value == ENGLISH else DEFAULT_LOCALE


static func text(source: String) -> String:
	if locale != ENGLISH or source.is_empty():
		return source
	var translated := ENGLISH_TRANSLATION.get_message(source)
	return source if translated.is_empty() else str(translated)
