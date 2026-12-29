return {
    -- Fast autocompletion engine
    {
        "saghen/blink.cmp",
        version = "1.*",
        opts = {
            keymap = { preset = "super-tab" }, -- tab to accept, Ctrl+n/p to navigate
            appearance = { nerd_font_variant = "mono" },
            sources = {
                default = { "lsp", "path", "snippets", "buffer" },
            },
        },
    },

    -- Mason GUI package manager
    {
        "mason-org/mason.nvim",
        opts = {},
    },

    -- Automatically wires any LSP you install in :Mason into Neovim
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
            "saghen/blink.cmp",
        },
        opts = {
            ensure_installed = { "lua_ls" },
            automatic_enable = true,
        },
    },

    -- Base LSP capabilities & shortcuts
    {
        "neovim/nvim-lspconfig",
        dependencies = { "saghen/blink.cmp" },
        config = function()
            -- Give autocompletion powers to whichever servers you install in :Mason
            vim.lsp.config("*", {
                capabilities = require("blink.cmp").get_lsp_capabilities(),
            })

            vim.lsp.config("clangd", {
                cmd = { "/usr/bin/clangd", "--background-index", "--clang-tidy" },
            })

            vim.lsp.config("rust_analyzer", {
                cmd = { vim.fn.expand("~/.cargo/bin/rust-analyzer") },
                workspace_required = false,
            })

            vim.lsp.enable({ "clangd", "rust_analyzer" })

            -- LSP shortcuts (activate automatically when a Mason LSP attaches)
            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(event)
                    local opts = { buffer = event.buf }
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
                    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
                    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
                    vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
                end,
            })
        end,
    },
}
