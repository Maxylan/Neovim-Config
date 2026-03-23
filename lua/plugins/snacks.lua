local P = {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
        --[[
        input = { enabled = true },
        scope = { enabled = true },
        bigfile = { enabled = true },
        quickfile = { enabled = true },
        statuscolumn = { enabled = true },
        notifier = { enabled = true },
        words = { enabled = true },
        ]]
        -- Disabled features, all others should be enabled by-default.
        scroll = { enabled = false },
        picker = { enabled = false },
        explorer = { enabled = false },
        dashboard = { enabled = false },
        indent = { enabled = false },
        keys = {
            { "<leader>e", false },
            { "<leader>E", false },
            { "<leader>fe", false },
            { "<leader>fE", false },
        }
    },
    keys = {
        { "<leader>e", false },
        { "<leader>E", false },
        { "<leader>fe", false },
        { "<leader>fE", false },
    }
}

return P
