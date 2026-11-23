return {
	{
		"RRethy/vim-illuminate",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			require("illuminate").configure({
				large_file_cutoff = 3000,
				should_enable = function(bufnr)
					return vim.bo[bufnr].buftype == ""
				end,
				filetypes_denylist = {
					"dirbuf",
					"dirvish",
					"fugitive",
					"snacks_terminal",
					"snacks_notif",
					"snacks_dashboard",
					"oil",
					"lazy",
					"mason",
					"TelescopePrompt",
				},
				filetype_overrides = {},
			})
		end,
	},
}
