# rift-rust-analyzer

Integrates an already-installed `rust-analyzer` with [rift](https://github.com/Monster0506/rift/).

## Requirements

`rust-analyzer` must be on your `PATH`.

## Installation

Add to `plugins.lua` in the Rift configuration directory:

```lua
{ "Monster0506/rift-rust-analyzer" },
```

Then run `:PluginSync` to install, or `:PluginInstall rift-rust-analyzer` if you added it later, and restart Rift.
riftpm clones plugins into `%APPDATA%\rift\plugins\` (Windows) or `~/.config/rift/plugins/` (Linux/Mac).

## Options

Set options from the configuration directory's `init.lua`:

```lua
rift.plugin.config("rift-rust-analyzer", {
    check_on_save = false,
})
```

| Option | Default | Meaning |
| --- | --- | --- |
| `command` | `"rust-analyzer"` | Binary name or full path. |
| `args` | `{}` | Extra command-line arguments. |
| `check_on_save` | `true` | Run clippy on save. |
| `proc_macros` | `true` | Enable proc-macro expansion. |
| `inlay_hints` | `true` | Show inlay hints. |

## Features

Registers rust-analyzer for Rust files with:

- Go to definition, references, hover docs
- Rename symbol
- Format on demand
- Diagnostics (shown inline)
- Code actions
- Clippy checks on save
- Proc-macro expansion
- Inlay hints (parameter names, types, chaining)
- Forces `tabwidth=4`, `expand_tabs=true` for all Rust buffers
