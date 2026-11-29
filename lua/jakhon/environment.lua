local local_bin = vim.fn.expand("~/.local/bin")
if vim.fn.isdirectory(local_bin) == 1 then
    local paths = vim.tbl_filter(function(path)
        return path ~= local_bin
    end, vim.split(vim.env.PATH or "", ":", { plain = true }))
    table.insert(paths, 1, local_bin)
    vim.env.PATH = table.concat(paths, ":")
end

-- These Lua plugins use LSP executables, not the remote-plugin hosts.
for _, provider in ipairs({ "node", "perl", "python3", "ruby" }) do
    vim.g["loaded_" .. provider .. "_provider"] = 0
end

-- macOS does not provide Linux's C.UTF-8 locale.
if vim.fn.has("macunix") == 1 and not vim.v.ctype:lower():match("utf%-?8") then
    vim.env.LANG = "en_US.UTF-8"
    vim.env.LC_CTYPE = "en_US.UTF-8"
    if vim.env.LC_ALL and vim.env.LC_ALL ~= "" then
        vim.env.LC_ALL = "en_US.UTF-8"
    end
    vim.cmd("language ctype en_US.UTF-8")
end
