return {
	{
		"f-person/git-blame.nvim",
		event = "VeryLazy",
		config = function()
			require("gitblame").setup({
				ignored_filetypes = {
					"snacks_terminal",
					"snacks_notif",
					"snacks_dashboard",
					"oil",
					"lazy",
					"mason",
					"TelescopePrompt",
				},
			})

			-- git-blame.nvim copies all buffer lines BEFORE checking buftype ~= "",
			-- which causes severe lag in terminal/TUI buffers with large scrollback.
			-- Guard all gitblame autocmds so they immediately return on non-file buffers.
			local ok, aus = pcall(vim.api.nvim_get_autocmds, { group = "gitblame" })
			if ok then
				for _, au in ipairs(aus) do
					local cb = au.callback
					if type(cb) == "function" then
						vim.api.nvim_del_autocmd(au.id)
						vim.api.nvim_create_autocmd(au.event, {
							group = "gitblame",
							pattern = au.pattern,
							callback = function(ev)
								if vim.bo[ev.buf].buftype ~= "" then
									return
								end
								return cb(ev)
							end,
						})
					end
				end
			end
		end,
	},
}
