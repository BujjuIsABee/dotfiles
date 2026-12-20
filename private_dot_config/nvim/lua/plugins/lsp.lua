-- Completion
vim.pack.add {
    gh "saghen/blink.cmp",
    gh "saghen/blink.lib",
}

local cmp = require "blink.cmp"
cmp.build():pwait()
cmp.setup()

-- Formatters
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

-- Parsers
vim.pack.add { gh "nvim-treesitter/nvim-treesitter" }

require("nvim-treesitter").install { "rust" }

-- =============================================================================
-- Language servers
-- =============================================================================

vim.pack.add {
    gh "mason-org/mason.nvim",
    gh "neovim/nvim-lspconfig",
}

require("mason").setup {
    ui = {
        border = "rounded",
    },
}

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
