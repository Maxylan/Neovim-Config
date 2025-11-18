
-- Mason, automatically installs & manages LSP's.
local Collection = {
    {
        'williamboman/mason.nvim',
        lazy = false,
        config = true,
    },
    {
        'williamboman/mason-lspconfig.nvim',
        lazy = false,
        
        -- Automatically install LSPs
        automatic_installation = false,
    },
}

return Collection
