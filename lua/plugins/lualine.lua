return {
	"nvim-lualine/lualine.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
		"catppuccin/nvim",
	},
	opts = {
		options = {
			theme = "catppuccin-nvim",
			component_separators = { left = "", right = "" },
			section_separators = { left = "", right = "" },
		},
	},
}
