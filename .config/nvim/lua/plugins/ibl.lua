return {
	{
		"lukas-reineke/indent-blankline.nvim",
		enabled = false, -- snacks.indent と重複して二重に動作していたため無効化
		main = "ibl",
		event = "VeryLazy",
		config = function()
			require("ibl").setup({
				indent = {
					char = "│",
				},
				scope = {
					enabled = true,
					show_start = false,
					show_end = false,
				},
			})
		end,
	},
}
