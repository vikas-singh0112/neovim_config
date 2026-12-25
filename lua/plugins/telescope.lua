return {
    "nvim-telescope/telescope.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope-ui-select.nvim",
    },
    event = "VeryLazy",
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Search text (grep)" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find open buffers" },
        { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Search Neovim help" },
    },
    config = function()
        local telescope = require("telescope")
        telescope.setup({
            extensions = {
                ["ui-select"] = {
                    require("telescope.themes").get_dropdown(),
                },
            },
        })
        telescope.load_extension("ui-select")
    end,
}

