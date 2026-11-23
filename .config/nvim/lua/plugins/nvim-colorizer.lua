return {
	{
		"NvChad/nvim-colorizer.lua",
		event = "VeryLazy",
		main = "colorizer",
		opts = {
			filetypes = {
				"*",
				"!snacks_terminal",
				"!lazygit",
				"!oil",
				"!lazy",
				"!mason",
				"!TelescopePrompt",
			},
			buftypes = {
				"*",
				"!terminal",
				"!nofile",
				"!prompt",
				"!popup",
			},
			options = {
				debounce_ms = 100,
			},
		},
	},
}
