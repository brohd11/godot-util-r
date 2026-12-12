#! namespace UtilR class UEngine

## Project setting read at runtime (and in the editor when allow_editor is false). Add it in
## Project Settings (Advanced) as a float; unset = 1.0. Can be changed at runtime with
## ProjectSettings.set_setting for an in-app UI scale option (affects UI built afterwards).
const UI_SCALE_SETTING = &"util_r/runtime_ui_scale"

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

## Scale for hardcoded UI px. In the editor: EditorInterface.get_editor_scale() (unless
## [param allow_editor] is false, e.g. a @tool preview of runtime UI). Otherwise the
## UI_SCALE_SETTING project setting, default 1.0. Don't combine with Window.content_scale_factor:
## that already scales fixed px, so leave the setting at 1.0 in apps that use it.
static func get_ui_scale(allow_editor := true) -> float:
	if allow_editor:
		var ei = get_editor_interface()
		if ei != null:
			return ei.get_editor_scale()
	var s = ProjectSettings.get_setting(UI_SCALE_SETTING, 1.0)
	return float(s) if (s is float or s is int) and s > 0 else 1.0
