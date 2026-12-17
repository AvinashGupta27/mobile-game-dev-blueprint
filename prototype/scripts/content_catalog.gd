extends RefCounted
class_name ContentCatalog

static func load_dictionary(resource_path: String) -> Dictionary:
	if not FileAccess.file_exists(resource_path):
		push_error("Content file does not exist: %s" % resource_path)
		return {}
	var file := FileAccess.open(resource_path, FileAccess.READ)
	if file == null:
		push_error("Could not open content file: %s" % resource_path)
		return {}
	var parser := JSON.new()
	var parse_result := parser.parse(file.get_as_text())
	if parse_result != OK:
		push_error(
			"Invalid JSON in %s at line %d: %s"
			% [resource_path, parser.get_error_line(), parser.get_error_message()]
		)
		return {}
	if typeof(parser.data) != TYPE_DICTIONARY:
		push_error("Content root must be a JSON object: %s" % resource_path)
		return {}
	return parser.data

static func has_required_keys(data: Dictionary, required_keys: Array[String]) -> bool:
	for key in required_keys:
		if not data.has(key):
			return false
	return true
