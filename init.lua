local M = {}

M.api_level = 1
M.options = {
    command = { type = "string", default = "rust-analyzer", desc = "Language server executable" },
    args = { type = "table", default = {}, desc = "Extra language server arguments" },
    check_on_save = { type = "boolean", default = true, desc = "Run clippy on save" },
    proc_macros = { type = "boolean", default = true, desc = "Expand procedural macros" },
    inlay_hints = { type = "boolean", default = true, desc = "Show inlay hints" },
}

---@param buf Buf
local function rust_indent(buf)
    buf:set_opt("tabwidth", 4)
    buf:set_opt("expandtabs", true)
end

---@param opts { command: string, args: string[], check_on_save: boolean, proc_macros: boolean, inlay_hints: boolean }
function M.setup(opts)
    rift.lsp.register({
        language     = "rust",
        command      = opts.command,
        args         = opts.args,
        root_markers = { "Cargo.toml", ".git" },
        capabilities = {
            "definition", "references", "hover", "rename",
            "format", "diagnostics", "code_actions",
        },
        initialization_options = {
            checkOnSave = opts.check_on_save,
            check       = { command = "clippy" },
            procMacro   = { enable = opts.proc_macros },
            inlayHints  = {
                enable         = opts.inlay_hints,
                parameterHints = { enable = true },
                typeHints      = { enable = true },
                chainingHints  = { enable = true },
            },
        },
    })

    rift.event.on("BufOpen", function(ev)
        ---@cast ev BufOpenEvent
        if ev.filetype == "rust" then rust_indent(ev.buf) end
    end)
    rift.event.on("FileTypeSet", function(ev)
        ---@cast ev FileTypeSetEvent
        if ev.new == "rust" then rust_indent(ev.buf) end
    end)
end

return M
