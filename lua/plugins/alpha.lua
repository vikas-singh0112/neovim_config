return {
	"goolord/alpha-nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		-- Quick action buttons wired to your Telescope & config setup
		dashboard.section.buttons.val = {
			dashboard.button("f", "  Find file", "<cmd>Telescope find_files<cr>"),
			dashboard.button("n", "  New file", "<cmd>ene <bar> startinsert<cr>"),
			dashboard.button("r", "  Recent files", "<cmd>Telescope oldfiles<cr>"),
			dashboard.button("g", "  Find text", "<cmd>Telescope live_grep<cr>"),
			dashboard.button("c", "  Config", "<cmd>e ~/.config/nvim/init.lua<cr>"),
			dashboard.button("l", "  Lazy", "<cmd>Lazy<cr>"),
			dashboard.button("q", "  Quit", "<cmd>qa<cr>"),
		}

		alpha.setup(dashboard.opts)
	end,
}
