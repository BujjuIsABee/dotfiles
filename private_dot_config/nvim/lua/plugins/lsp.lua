-- Blink
vim.pack.add {
    gh "saghen/blink.cmp",
    gh "saghen/blink.lib",
}

local cmp = require "blink.cmp"
cmp.build():pwait()
cmp.setup()

-- Conform
vim.pack.add { gh "stevearc/conform.nvim" }

require("conform").setup {
    formatters_by_ft = {
        lua = { "stylua" },
        rust = { "rustfmt" },
    },
    format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
    },
    formatters = {
        stylua = {
            prepend_args = {
                -- stylua: ignore start
                "--indent-type", "Spaces",
                "--indent-width", "4",
                "--call-parentheses", "None",
                -- stylua: ignore end
            },
        },
    },
}

-- Mason
vim.pack.add { gh "mason-org/mason.nvim" }

require("mason").setup {
    ui = {
        border = "rounded",
    },
}

-- TreeSitter
vim.pack.add { gh "nvim-treesitter/nvim-treesitter" }

require("nvim-treesitter").install { "c", "lua", "rust" }

-- =============================================================================
-- Language servers
-- =============================================================================

vim.pack.add { gh "neovim/nvim-lspconfig" }

-- C
vim.lsp.enable "clangd"

-- Lua
vim.lsp.enable "lua_ls"
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            workspace = {
                library = {
                    vim.env.VIMRUNTIME,
                },
            },
        },
    },
})

-- Rust
vim.pack.add { gh "mrcjkb/rustaceanvim" }
