-- Colors match the tmux statusline (Solarized, arrow separators)
local c = {
    cream = "#eee8d5",
    grey = "#93a1a1",
    text = "#839496",
    dark = "#00141A",
    base = "#073642",
    ink = "#15161E",
    gold = "#b58900",
    blue = "#278BD3",
    magenta = "#D33682",
    red = "#dc322f",
    green = "#859900",
}

local function mode(bg)
    return {
        a = { fg = c.base, bg = bg, gui = "bold" },
        b = { fg = c.ink, bg = c.grey },
        c = { fg = c.text, bg = c.dark },
    }
end

local theme = {
    normal = mode(c.cream),
    insert = mode(c.gold),
    visual = mode(c.magenta),
    replace = mode(c.red),
    command = mode(c.green),
    inactive = {
        a = { fg = c.text, bg = c.base },
        b = { fg = c.text, bg = c.dark },
        c = { fg = c.text, bg = c.dark },
    },
}

return {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("lualine").setup({
            options = {
                theme = theme,
                section_separators = { left = "\u{e0b0}", right = "\u{e0b2}" },
                component_separators = { left = "\u{e0b1}", right = "\u{e0b3}" },
            },
            sections = {
                -- dark counters so they stay readable on the light grey b-section
                lualine_b = {
                    "branch",
                    {
                        "diff",
                        diff_color = {
                            added = { fg = "#3b5400" },
                            modified = { fg = "#7a4f00" },
                            removed = { fg = "#a1201d" },
                        },
                    },
                    {
                        "diagnostics",
                        diagnostics_color = {
                            error = { fg = "#a1201d" },
                            warn = { fg = "#7a4f00" },
                            info = { fg = "#0b5f8a" },
                            hint = { fg = "#0b6b63" },
                        },
                    },
                },
                lualine_c = { { "filename", path = 3 } },
            },
        })
    end,
}
