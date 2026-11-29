local parsers = {
    "lua",
    "vim",
    "vimdoc",
    "bash",
    "python",
    "html",
    "htmldjango",
    "css",
    "javascript",
    "typescript",
    "tsx",
    "c",
    "cpp",
    "json",
    "yaml",
    "toml",
    "markdown",
    "markdown_inline",
    "rust",
}

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main", -- master does not support Neovim 0.12.
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install(parsers)

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("JakhonTreesitter", { clear = true }),
            callback = function(event)
                if not pcall(vim.treesitter.start, event.buf) then
                    return
                end
                if vim.bo[event.buf].filetype ~= "python" then
                    vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
