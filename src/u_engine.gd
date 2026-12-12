#! namespace UtilR class UEngine

static func get_editor_interface():
	if Engine.is_editor_hint() and Engine.has_singleton(&"EditorInterface"):
		return Engine.get_singleton(&"EditorInterface")
	return null

## EditorInterface.get_editor_scale() inside the editor, else 1.0. Multiply hardcoded px by this:
## the editor scales its theme, not its viewport. At runtime a game scales fixed px through
## Window.content_scale_factor, so 1.0 avoids doubling it.
static func get_editor_scale() -> float:
	var ei = get_editor_interface()
	return ei.get_editor_scale() if ei != null else 1.0
