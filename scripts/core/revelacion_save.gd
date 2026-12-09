extends RefCounted

const VERSION := 1
const SECTION := "revelacion"


static func load_occult(path: String) -> bool:
	var config := ConfigFile.new()
	if path.is_empty() or config.load(path) != OK:
		return false
	var version: Variant = config.get_value(SECTION, "version", 0)
	if not version is int or version != VERSION:
		return false
	var reality: Variant = config.get_value(SECTION, "reality", "")
	return reality is String and reality == "oculta"


static func save_reality(path: String, in_occult: bool) -> Error:
	if path.is_empty():
		return OK

	var config := ConfigFile.new()
	config.set_value(SECTION, "version", VERSION)
	config.set_value(SECTION, "reality", "oculta" if in_occult else "manifiesta")
	var temporary_path := path + ".%d.tmp" % OS.get_process_id()
	var error := config.save(temporary_path)
	if error != OK:
		return error
	error = DirAccess.rename_absolute(temporary_path, path)
	if error != OK:
		DirAccess.remove_absolute(temporary_path)
	return error
