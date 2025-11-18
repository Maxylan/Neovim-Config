-- Nvim-lsp-file-operations, more LSP / Code Action integrations, compatible with nvim-tree.
-- @source https://github.com/antosha417/nvim-lsp-file-operations

local P = {
    "antosha417/nvim-lsp-file-operations",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-tree.lua",
    },
    config = function()
      require("lsp-file-operations").setup()
    end,
}

return P
