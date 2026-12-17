extends RefCounted
## PathHelper: an icon name that can't be resolved (no editor theme at runtime, or a bad name)
## gives an item with no icon (no editor) or the theme's empty icon (editor) instead of a crash.

const PathHelper = preload("res://addons/_lib/util_r/src/node/popup/path_helper.gd")
const Options = preload("res://addons/_lib/util_r/src/node/popup/options.gd")


static func run_tests() -> Dictionary:
	var failures:Array[String] = []
	var options = Options.new()
	options.add_option("Plain", func(): pass, ["NoSuchIcon__"])
	options.add_radio_option("Radio", func(): pass, true, ["NoSuchIcon__"])
	options.add_option("Sub/Leaf", func(): pass, ["NoSuchIcon__", "NoSuchIcon__"])
	var popup = PopupMenu.new()
	PathHelper.parse_dict_static(options.get_options(), popup, func(_id, _popup): pass)

	_expect(failures, "both top-level items and the submenu exist, got %d" % popup.item_count, popup.item_count == 3)
	if popup.item_count == 3:
		_expect(failures, "plain item exists", popup.get_item_text(0) == "Plain")
		_expect(failures, "radio item stays a checked radio", popup.get_item_text(1) == "Radio" and popup.is_item_radio_checkable(1) and popup.is_item_checked(1))
		var sub = popup.get_item_submenu_node(2)
		_expect(failures, "submenu leaf exists", sub != null and sub.item_count == 1 and sub.get_item_text(0) == "Leaf")
	for child in popup.get_children():
		child.free()
	popup.free()
	return {"result": failures.size(), "output": failures}

static func _expect(failures:Array[String], what:String, ok:bool) -> void:
	if not ok:
		failures.append(what)
