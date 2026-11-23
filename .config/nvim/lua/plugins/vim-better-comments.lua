return {
	{
		"jbgutierrez/vim-better-comments",
		event = { "BufReadPost", "BufNewFile" },
		init = function()
			vim.g.bettercomments_skipped = {
				"snacks_terminal",
				"snacks_notif",
				"snacks_dashboard",
				"oil",
				"lazy",
				"mason",
				"help",
				"qf",
			}
		end,
	},
}
