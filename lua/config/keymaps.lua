-- @Maxylan "neomax"
-- Global Remaps / Mappings

-- WhichKey utilities.
local Wk = require("which-key")

-- Remove lazyvim's overrides..
vim.keymap.del('v', '<')
vim.keymap.del('v', '>')

-- Add custom mappings with `.add({..})` for richer functionality.
Wk.add({
    { '<', '<', desc = "Indent left", mode = "v" },
    { '>', '>', desc = "Indent right", mode = "v" },
    -- { ";", ":", desc = "We all make mistakes (:)" },
    { "<C-q>", vim.cmd.q, desc = "Close the current buffer (:q)" },
    { "<leader>q", vim.cmd.q, desc = "Close the current buffer (:q)" },
    -- { "<leader>fe", vim.cmd.Ex, desc = "Open nvim's standard file browser (:Ex)" },
    { "<leader>o", "<C-O>", desc = "Return to last position (C-O)", mode = "n" },
    {
        "<leader>w",
        group = "Windows",
        expand = function()
            return require("which-key.extras").expand.win()
        end,
        mode = "n",
    },
    {
        "<leader>b",
        group = "Buffers",
        expand = function()
            return require("which-key.extras").expand.buf()
        end,
        mode = "n",
    },
    { "K", vim.lsp.buf.hover, desc = "Hover over text (LSP)", mode = { "n", "v" } },
    { "<leader>k", vim.lsp.buf.hover, desc = "Hover over text (LSP)", mode = "n" },
    { "ök", vim.lsp.buf.code_action, desc = "Perform some Code Action (LSP)", mode = { "n", "v" } },
    { "<leader><C-k>", vim.lsp.buf.code_action, desc = "Perform some Code Action (LSP)", mode = "n" },
    { "öf", vim.lsp.buf.format, desc = "Format Code (LSP)", mode = { "n", "v" } },
    { "<C-f>", vim.lsp.buf.format, desc = "Format Code (LSP)", mode = "i" },
    { "<leader><C-f>", vim.lsp.buf.format, desc = "Format Code (LSP)", mode = { "n", "v" } },
    { "Ö", vim.diagnostic.open_float, desc = "Open Diagnostic Float (LSP)", mode = { "n", "v" } },
    { "öö", vim.diagnostic.open_float, desc = "Open Diagnostic Float (LSP)", mode = { "n", "v" } },
    { "<leader><C-d>", vim.diagnostic.open_float, desc = "Open Diagnostic Float (LSP)", mode = "n" },
    { "<Esc>", "<C-\\><C-n>", desc = "Exit Terminal Insert Mode (C-\\-C-N)", mode = "t" },
    {
        "<C-Up>",
        function()
            vim.api.nvim_command(":resize +2")
        end,
        desc = "Resize horizontal +",
        mode = { "n", "v" },
    },
    {
        "<C-Down>",
        function()
            vim.api.nvim_command(":resize -2")
        end,
        desc = "Resize horizontal -",
        mode = { "n", "v" },
    },
    {
        "<C-Right>",
        function()
            vim.api.nvim_command(":vertical resize +2")
        end,
        desc = "Resize vertical +",
        mode = { "n", "v" },
    },
    {
        "<C-Left>",
        function()
            vim.api.nvim_command(":vertical resize -2")
        end,
        desc = "Resize vertical -",
        mode = { "n", "v" },
    },
})

-- Git mappings with `g`..
Wk.add({
    "<leader>g",
    mode = "n",
    group = "Git",
    {
        "<leader>gb",
        function()
            vim.cmd.Gitsigns("blame_line")
        end,
        desc = "Git blame to find the culprit (:Gitsigns)",
    },
    {
        "<leader>gl",
        function()
            vim.cmd.Gitsigns("toggle_current_line_blame")
        end,
        desc = "Toggle current line git blaming (:Gitsigns)",
    },
    {
        "<leader>gw",
        function()
            vim.cmd.Gitsigns("toggle_word_diff")
        end,
        desc = "Toggle current line git diffing (:Gitsigns)",
    },
    {
        "<leader>gd",
        function()
            vim.cmd.Gitsigns("diffthis")
        end,
        desc = "Git diff this file (:Gitsigns)",
    },
})

-- Goto-custom mappings with `g`..
Wk.add({
    "g",
    mode = { "n", "v" },
    group = "g/GOTO",
    { "gl", "$", desc = "Go to line-end ($)" },
    { "gh", "_", desc = "Go to line-start (first word) (_)" },
    { "g^", "^", desc = "Go to line-start alternative (^)" },
    { "gH", "0", desc = "Go to *actual* line-start (0)" },
    { "gi", vim.diagnostic.goto_next, desc = "Go to next diagnostic ([d)" },
    { "gI", vim.diagnostic.goto_prev, desc = "Go to previous diagnostic (]d)" },
    { "gd", "<C-]>", desc = "Go to 'definition' (C-])" },
    { "gD", "g<C-]>", desc = "Go to 'definition' (g-C-])" },
    { "gr", vim.lsp.buf.references, desc = "Go to 'references' (C-])" },
    { "gR", vim.lsp.buf.references, desc = "Go to 'references' (g-C-])" },
    { "gT", "<C-T>", desc = "Go to 'tag' in 'stack' (C-T)" },
})

-- Custom window mappings with `w`..
Wk.add({
    "<C-w>",
    mode = { "n", "v" },
    group = "Windows and Tabs",
    {
        "§",
        mode = "n",
        function()
            vim.cmd(":tabnext")
        end,
        desc = "Next tab (:tabnext)",
    },
    {
        "<C-w>tn",
        function()
            vim.cmd(":tabnew")
        end,
        desc = "Open new tab (:tabnew)",
    },
    {
        "<C-w>tc",
        function()
            vim.cmd(":tabclose")
        end,
        desc = "Close current tab (:tabclose)",
    },
    {
        "<C-w><C-t>",
        function()
            vim.cmd(":-tabedit %")
        end,
        desc = "Open file in new tab (:tabedit)",
    },
})

-- Require Telescope to create mappings for it.
-- @see https://github.com/nvim-telescope/telescope.nvim?tab=readme-ov-file#usage
local T = require("telescope.builtin")

Wk.add({
    "<leader>f",
    mode = { "n", "v" },
    group = "Telescope",
    { "<leader>ff", T.find_files, desc = "Fuzzy-find Files with Telescope" },
    { "<leader>fg", T.live_grep, desc = "Live Grep with Telescope" },
    { "<leader>fb", T.buffers, desc = "List Buffers with Telescope" },
    { "<leader>fh", T.help_tags, desc = "Telescope 'Help Tags'" },
    { "<leader>ft", T.treesitter, desc = "Fuzz over Treesitter nodes with Telescope" },
    { "<leader>fG", T.git_commits, desc = "List git commits with Telescope" },
})

local NT = require("nvim-tree.api")

-- Nvim-Tree mappings with `e`..
Wk.add({
    "<leader>e",
    mode = "n",
    group = "Nvim-Tree",
    { "<leader>g?", desc = "Show mappings (nvim-tree-api)" },
    { "<leader>e?", NT.tree.toggle_help, desc = "Show help (nvim-tree-api)" },
    { "<leader>ee", vim.cmd.NvimTreeToggle, desc = "Open/Close File Tree (nvim-tree)" },
    { "<leader>er", NT.tree.reload, desc = "Reload File Tree (nvim-tree-api)" },
})

-- Diagnostics
Wk.add({
    "<leader>x",
    mode = { "n", "v" },
    group = "Diagnostics",
    { "<leader>xa", function()
        for _, client in ipairs(vim.lsp.get_clients()) do
        require("workspace-diagnostics").populate_workspace_diagnostics(client, 0)
        end
    end, desc = "Find all diagnostics (workspace-diagnostics)" },
})

-- Copilot
Wk.add({
    "<leader>c",
    mode = { "n", "v" },
    group = "Copilot",
    { "<leader>ccq", function()
        local input = vim.fn.input("Quick Chat: ")
        if input ~= "" then
            require("CopilotChat").ask(input, {
                selection = require("CopilotChat.select").selection
            })
        end
    end, desc = "CopilotChat - Quick chat" },
    { '<leader>ccs', function()
        local input = vim.fn.input("Perplexity: ")
        if input ~= "" then
            require("CopilotChat").ask(input, {
                agent = "perplexityai",
                selection = false,
            })
        end
    end, desc = "CopilotChat - Perplexity Search" }
})
