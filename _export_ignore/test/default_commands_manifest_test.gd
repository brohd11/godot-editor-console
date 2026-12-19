extends SceneTree
## Every default command (name/name.gd under default_commands/) is in the manifest and loads.
## A missing entry still works in dev but drops out of bundled exports (EditorExtensions).
## Headless: godot --headless --path . --script res://addons/editor_console/_export_ignore/test/default_commands_manifest_test.gd
const Manifest = preload("res://addons/editor_console/src/default_commands/manifest.gd")
const Sh = preload("res://addons/_lib/gdsh/_ns/gd_sh.gd")


func _initialize():
	var res = run_tests()
	print("\n".join(res.output))
	quit(0 if res.result == 0 else 1)


static func run_tests() -> Dictionary:
	var out := []
	var failures := 0
	var listed = Manifest.COMMANDS.map(func(script): return script.resource_path)
	var on_disk := []
	var manifest:Script = Manifest
	_collect(manifest.resource_path.get_base_dir(), on_disk)
	for path in on_disk:
		if not path in listed:
			out.append("FAIL not in manifest: " + path)
			failures += 1
	for path in listed:
		if Sh.Load.load_command(path) == null:
			out.append("FAIL load: " + path)
			failures += 1
	out.append("%d commands on disk, %d in manifest; %d failed" % [on_disk.size(), listed.size(), failures])
	return {"result": failures, "output": out}


static func _collect(dir:String, out:Array) -> void:
	for name in DirAccess.get_directories_at(dir):
		var sub = dir.path_join(name)
		if FileAccess.file_exists(sub.path_join(name + ".gd")):
			out.append(sub.path_join(name + ".gd"))
		_collect(sub, out)
