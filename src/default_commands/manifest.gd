extends RefCounted
## Preloads every default command so exporters that follow preloads ship them: subcommands are
## found by directory listing, which a bundle's dependency scan can't see. default.gd registers
## through these consts, so the paths follow the bundled copy. A new command must be listed here
## (default_commands_manifest_test checks it).

const FORMAT = preload("res://addons/editor_console/src/default_commands/format/format.gd")
const CONFIG = preload("res://addons/editor_console/src/default_commands/config/config.gd")
const MISC = preload("res://addons/editor_console/src/default_commands/misc/misc.gd")
const EDITOR_CONSOLE = preload("res://addons/editor_console/src/default_commands/misc/editor_console/editor_console.gd")

const COMMANDS = [
	FORMAT,
	preload("res://addons/editor_console/src/default_commands/format/bundle/bundle.gd"),
	preload("res://addons/editor_console/src/default_commands/format/infer/infer.gd"),
	preload("res://addons/editor_console/src/default_commands/format/text/text.gd"),
	CONFIG,
	preload("res://addons/editor_console/src/default_commands/config/alias/alias.gd"),
	preload("res://addons/editor_console/src/default_commands/config/command/command.gd"),
	preload("res://addons/editor_console/src/default_commands/config/command/new/new.gd"),
	preload("res://addons/editor_console/src/default_commands/config/global/global.gd"),
	preload("res://addons/editor_console/src/default_commands/config/global/registry/registry.gd"),
	preload("res://addons/editor_console/src/default_commands/config/open/open.gd"),
	preload("res://addons/editor_console/src/default_commands/config/reload/reload.gd"),
	preload("res://addons/editor_console/src/default_commands/config/scope/scope.gd"),
	preload("res://addons/editor_console/src/default_commands/config/scope/dereg/dereg.gd"),
	preload("res://addons/editor_console/src/default_commands/config/scope/reg/reg.gd"),
	preload("res://addons/editor_console/src/default_commands/config/startup/startup.gd"),
	preload("res://addons/editor_console/src/default_commands/config/stream/stream.gd"),
	preload("res://addons/editor_console/src/default_commands/config/undo/undo.gd"),
	MISC,
	preload("res://addons/editor_console/src/default_commands/misc/color_picker/color_picker.gd"),
	EDITOR_CONSOLE,
	preload("res://addons/editor_console/src/default_commands/misc/editor_console/gdaddon/gdaddon.gd"),
	preload("res://addons/editor_console/src/default_commands/misc/editor_console/generate_command_doc/generate_command_doc.gd"),
	preload("res://addons/editor_console/src/default_commands/misc/editor_console/hide_log/hide_log.gd"),
	preload("res://addons/editor_console/src/default_commands/misc/editor_console/mcp/mcp.gd"),
	preload("res://addons/editor_console/src/default_commands/misc/editor_console/os/os.gd"),
	preload("res://addons/editor_console/src/default_commands/misc/editor_console/term/term.gd"),
	preload("res://addons/editor_console/src/default_commands/misc/editor_console/terminal/terminal.gd"),
	preload("res://addons/editor_console/src/default_commands/misc/editor_console/test/test.gd"),
]
