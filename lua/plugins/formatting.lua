return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "<leader>gf",
            function()
                require("conform").format({ async = true, lsp_format = "fallback" })
            end,
            desc = "Format file",
        },
    },
    opts = {
        formatters_by_ft = {
            c = { "clang-format" },       -- Uses your system clang-format
            rust = { "rustfmt" },         -- Uses your system rustfmt
            -- javascript = { "prettier" },  -- Install prettier in :Mason
            -- typescript = { "prettier" },
            -- javascriptreact = { "prettier" },
            -- typescriptreact = { "prettier" },
            lua = { "stylua" },           -- Optional: install stylua in :Mason
        },
        format_on_save = {
            timeout_ms = 500,
            lsp_format = "fallback",
        },
    },
}

