# Neovim checkup — 2026-11-03

Fixed:
- HTML/Django file detection raised `malformed pattern (ends with '%')`.
- macOS recursive LSP file watching exhausted descriptors (`EMFILE`). Dynamic external-file watching is disabled on macOS; open-buffer edits/saves still reach LSP servers. Reopen Neovim after large external file-tree changes if a server needs to rescan.
- Invalid macOS locale fell back to `C`; UTF-8 is restored when needed.
- Unused remote-plugin providers and LuaRocks support are disabled. Python/JS language servers remain enabled.
- User executables in `~/.local/bin` are available independently of Codex.

Verified:
- 36 plugins loaded successfully.
- 11 file cases: Python, Lua, JavaScript, TypeScript, JSON, CSS, HTML, Django templates, C, C++, Markdown.
- LSP attachment, Treesitter parsing and formatting: 85 checks passed.
- Actual Pyright completion, live type diagnostics, Django snippet expansion, Neo-tree/Telescope/Undotree/Trouble open-close: 8 checks passed.
- All 12 configured Mason packages are installed.
- Rust compiler, standard library and Cargo 1.98.0 installed from existing cached official distribution archives to `~/.local`; a Rust program compiled and ran.

Remaining:
- `rust-analyzer` is missing. Download failed because this session cannot resolve github.com. In Neovim with working internet, run `:MasonInstall rust-analyzer`, wait for completion, then restart Neovim. Rust LSP is not operational until then.
- rustaceanvim v4 uses deprecated `vim.validate` table syntax. This is a compatibility warning in that plugin, not a startup failure; upgrading the plugin requires network access and a compatibility review.
- Optional tree-sitter CLI (grammar generation) and nvim-dap (debugging) are not installed; existing parsers and editing do not require them.
- Ruff log entries about indentation came from invalid Python source; the formatter correctly rejects unparsable code. This audit did not modify project files.
- GUI appearance and interactive shell PTY behavior were not verified by the headless tests.

Backup before edits: `~/.nvim-backup-20261103-174526`.
Detailed results and health output: `~/.local/state/nvim/checkup-20261103/`.
Existing user change to lazy-lock.json was preserved. No GitHub push was performed.
