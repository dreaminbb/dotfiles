return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		bigfile = { enabled = true },
		dashboard = { enabled = true },
		explorer = { enabled = false },
		indent = { enabled = true },
		input = { enabled = true },
		notifier = {
			enabled = true,
			timeout = 3000,
		},
		picker = { enabled = true },
		quickfile = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = false },
		statuscolumn = { enabled = true },
		words = { enabled = true },

		styles = {
			float = {
				border = "rounded",
			},
		},

		lazygit = {
			configure = false, -- snacks による Lazygit の自動設定・テーマ同期・統合をオフ
			win = {
				position = "float",
				border = "rounded",
				width = 0.9,
				height = 0.9,
				bo = {
					scrollback = 1, -- TUI のためスクロール履歴を溜めない
					bufhidden = "wipe", -- 閉じたときにバッファを裏に残さず完全破棄
				},
			},
		},

		terminal = {
			win = {
				bo = {
					scrollback = 2000,
				},
				keys = {
					nav_h = { "<C-w>h", "<cmd>TmuxNavigateLeft<cr>", mode = "t", desc = "Move left" },
					nav_j = { "<C-w>j", "<cmd>TmuxNavigateDown<cr>", mode = "t", desc = "Move down" },
					nav_k = { "<C-w>k", "<cmd>TmuxNavigateUp<cr>", mode = "t", desc = "Move up" },
					nav_l = { "<C-w>l", "<cmd>TmuxNavigateRight<cr>", mode = "t", desc = "Move right" },
				},
			},
		},
	},

	keys = {
		-- Top Pickers & Explorer
		{
			"<leader><space>",
			function()
				Snacks.picker.smart()
			end,
			desc = "Smart Find Files",
		},
		{
			"<leader>,",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Buffers",
		},
		{
			"<leader>/",
			function()
				Snacks.picker.grep()
			end,
			desc = "Grep",
		},
		{
			"<leader>:",
			function()
				Snacks.picker.command_history()
			end,
			desc = "Command History",
		},
		{
			"<leader>n",
			function()
				Snacks.picker.notifications()
			end,
			desc = "Notification History",
		},
		{
			"<leader>b",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Buffers",
		},
		{
			"<leader>fc",
			function()
				Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "Find Config File",
		},
		{
			"<leader>ff",
			function()
				Snacks.picker.files()
			end,
			desc = "Find Files",
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.git_files()
			end,
			desc = "Find Git Files",
		},
		{
			"<leader>fp",
			function()
				Snacks.picker.projects()
			end,
			desc = "Projects",
		},
		{
			"<leader>fr",
			function()
				Snacks.picker.recent()
			end,
			desc = "Recent",
		},
		-- git
		{
			"<leader>gb",
			function()
				Snacks.picker.git_branches()
			end,
			desc = "Git Branches",
		},
		{
			"<leader>gl",
			function()
				Snacks.picker.git_log()
			end,
			desc = "Git Log",
		},
		{
			"<leader>gL",
			function()
				Snacks.picker.git_log_line()
			end,
			desc = "Git Log Line",
		},
		{
			"<leader>gs",
			function()
				Snacks.picker.git_status()
			end,
			desc = "Git Status",
		},
		{
			"<leader>gS",
			function()
				Snacks.picker.git_stash()
			end,
			desc = "Git Stash",
		},
		{
			"<leader>gd",
			function()
				Snacks.picker.git_diff()
			end,
			desc = "Git Diff (Hunks)",
		},
		{
			"<leader>gf",
			function()
				Snacks.picker.git_log_file()
			end,
			desc = "Git Log File",
		},
		-- gh
		{
			"<leader>gi",
			function()
				Snacks.picker.gh_issue()
			end,
			desc = "GitHub Issues (open)",
		},
		{
			"<leader>gI",
			function()
				Snacks.picker.gh_issue({ state = "all" })
			end,
			desc = "GitHub Issues (all)",
		},
		-- Grep
		{
			"<leader>sb",
			function()
				Snacks.picker.lines()
			end,
			desc = "Buffer Lines",
		},
		{
			"<leader>sB",
			function()
				Snacks.picker.grep_buffers()
			end,
			desc = "Grep Open Buffers",
		},
		{
			"<leader>sg",
			function()
				Snacks.picker.grep()
			end,
			desc = "Grep",
		},
		{
			"<leader>sw",
			function()
				Snacks.picker.grep_word()
			end,
			desc = "Visual selection or word",
			mode = { "n", "x" },
		},
		-- search
		{
			'<leader>s"',
			function()
				Snacks.picker.registers()
			end,
			desc = "Registers",
		},
		{
			"<leader>s/",
			function()
				Snacks.picker.search_history()
			end,
			desc = "Search History",
		},
		{
			"<leader>sa",
			function()
				Snacks.picker.autocmds()
			end,
			desc = "Autocmds",
		},
		{
			"<leader>sb",
			function()
				Snacks.picker.lines()
			end,
			desc = "Buffer Lines",
		},
		{
			"<leader>sc",
			function()
				Snacks.picker.command_history()
			end,
			desc = "Command History",
		},
		{
			"<leader>sC",
			function()
				Snacks.picker.commands()
			end,
			desc = "Commands",
		},
		{
			"<leader>sd",
			function()
				Snacks.picker.diagnostics()
			end,
			desc = "Diagnostics",
		},
		{
			"<leader>sD",
			function()
				Snacks.picker.diagnostics_buffer()
			end,
			desc = "Buffer Diagnostics",
		},
		{
			"<leader>sh",
			function()
				Snacks.picker.help()
			end,
			desc = "Help Pages",
		},
		{
			"<leader>sH",
			function()
				Snacks.picker.highlights()
			end,
			desc = "Highlights",
		},
		{
			"<leader>si",
			function()
				Snacks.picker.icons()
			end,
			desc = "Icons",
		},
		{
			"<leader>sj",
			function()
				Snacks.picker.jumps()
			end,
			desc = "Jumps",
		},
		{
			"<leader>sk",
			function()
				Snacks.picker.keymaps()
			end,
			desc = "Keymaps",
		},
		{
			"<leader>sl",
			function()
				Snacks.picker.loclist()
			end,
			desc = "Location List",
		},
		{
			"<leader>sm",
			function()
				Snacks.picker.marks()
			end,
			desc = "Marks",
		},
		{
			"<leader>sM",
			function()
				Snacks.picker.man()
			end,
			desc = "Man Pages",
		},
		{
			"<leader>sp",
			function()
				Snacks.picker.lazy()
			end,
			desc = "Search for Plugin Spec",
		},
		{
			"<leader>sq",
			function()
				Snacks.picker.qflist()
			end,
			desc = "Quickfix List",
		},
		{
			"<leader>sR",
			function()
				Snacks.picker.resume()
			end,
			desc = "Resume",
		},
		{
			"<leader>su",
			function()
				Snacks.picker.undo()
			end,
			desc = "Undo History",
		},
		-- LSP
		{
			"gd",
			function()
				Snacks.picker.lsp_definitions()
			end,
			desc = "Goto Definition",
		},
		{
			"gD",
			function()
				Snacks.picker.lsp_declarations()
			end,
			desc = "Goto Declaration",
		},
		{
			"gr",
			function()
				Snacks.picker.lsp_references()
			end,
			nowait = true,
			desc = "References",
		},
		{
			"gI",
			function()
				Snacks.picker.lsp_implementations()
			end,
			desc = "Goto Implementation",
		},
		{
			"gy",
			function()
				Snacks.picker.lsp_type_definitions()
			end,
			desc = "Goto T[y]pe Definition",
		},
		{
			"gai",
			function()
				Snacks.picker.lsp_incoming_calls()
			end,
			desc = "C[a]lls Incoming",
		},
		{
			"gao",
			function()
				Snacks.picker.lsp_outgoing_calls()
			end,
			desc = "C[a]lls Outgoing",
		},
		{
			"<leader>ss",
			function()
				Snacks.picker.lsp_symbols()
			end,
			desc = "LSP Symbols",
		},
		{
			"<leader>sS",
			function()
				Snacks.picker.lsp_workspace_symbols()
			end,
			desc = "LSP Workspace Symbols",
		},
		-- Other
		{
			"<leader>z",
			function()
				Snacks.zen()
			end,
			desc = "Toggle Zen Mode",
		},
		{
			"<leader>Z",
			function()
				Snacks.zen.zoom()
			end,
			desc = "Toggle Zoom",
		},
		{
			"<leader>.",
			function()
				Snacks.scratch()
			end,
			desc = "Toggle Scratch Buffer",
		},
		{
			"<leader>S",
			function()
				Snacks.scratch.select()
			end,
			desc = "Select Scratch Buffer",
		},
		{
			"<leader>n",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "Notification History",
		},
		{
			"<leader>bd",
			function()
				Snacks.bufdelete()
			end,
			desc = "Delete Buffer",
		},
		{
			"<leader>cR",
			function()
				Snacks.rename.rename_file()
			end,
			desc = "Rename File",
		},
		{
			"<leader>gB",
			function()
				Snacks.gitbrowse()
			end,
			desc = "Git Browse",
			mode = { "n", "v" },
		},
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},
		{
			"<leader>un",
			function()
				Snacks.notifier.hide()
			end,
			desc = "Dismiss All Notifications",
		},
		-- Terminal
		{
			"<c-\\>",
			function()
				if vim.v.count > 0 then
					Snacks.terminal.toggle(nil, {
						count = vim.v.count,
						win = { position = "bottom", height = 0.3 },
					})
					return
				end
				-- 表示中のターミナルがあればすべて隠す
				local visible = vim.tbl_filter(function(t)
					return t:win_valid()
				end, Snacks.terminal.list())
				if #visible > 0 then
					for _, t in ipairs(visible) do
						t:hide()
					end
					return
				end
				-- 非表示の分割ターミナルがあれば再表示、なければ1番を水平分割で開く
				local hidden = vim.tbl_filter(function(t)
					return t.opts.position ~= "float"
				end, Snacks.terminal.list())
				table.sort(hidden, function(a, b)
					local ia = vim.b[a.buf] and vim.b[a.buf].snacks_terminal and vim.b[a.buf].snacks_terminal.id or 99
					local ib = vim.b[b.buf] and vim.b[b.buf].snacks_terminal and vim.b[b.buf].snacks_terminal.id or 99
					return ia < ib
				end)
				if #hidden > 0 then
					for _, t in ipairs(hidden) do
						t:show()
					end
					hidden[1]:focus()
				else
					Snacks.terminal.toggle(nil, {
						count = 1,
						win = { position = "bottom", height = 0.3 },
					})
				end
			end,
			mode = { "n", "t" },
			desc = "Toggle Terminal",
		},
		{
			"<leader>th",
			function()
				if vim.v.count > 0 then
					Snacks.terminal.toggle(nil, {
						count = vim.v.count,
						win = { position = "bottom", height = 0.3 },
					})
					return
				end
				local terms = Snacks.terminal.list()
				local bottom_visible = false
				local used = {}
				for _, t in ipairs(terms) do
					local info = vim.b[t.buf] and vim.b[t.buf].snacks_terminal
					if info and not info.env and info.id then
						used[info.id] = t
					end
					if t:win_valid() and t.opts.position == "bottom" then
						bottom_visible = true
					end
				end
				-- まだ下にターミナルが表示されていなければ既存の水平ターミナルをすべて表示（なければ1番を作成）
				if not bottom_visible then
					local shown = nil
					for id = 1, 20 do
						if used[id] then
							used[id]:show()
							shown = shown or used[id]
						end
					end
					if shown then
						shown:focus()
						return
					end
					Snacks.terminal.open(nil, {
						count = 1,
						win = { position = "bottom", height = 0.3 },
					})
					return
				end
				-- すでに下にターミナルが開いている場合は、非表示の水平ターミナルがあればそれを表示し、なければ新しい番号で追加分割（スタック）して開く
				for id = 1, 20 do
					if used[id] and not used[id]:win_valid() then
						used[id]:show():focus()
						return
					end
				end
				local next_id = 1
				while used[next_id] do
					next_id = next_id + 1
				end
				Snacks.terminal.open(nil, {
					count = next_id,
					win = { position = "bottom", height = 0.3 },
				})
			end,
			desc = "Terminal Horizontal ( Open / Split )",
		},
		{
			"<leader>tv",
			function()
				if vim.v.count > 0 then
					Snacks.terminal.toggle(nil, {
						count = vim.v.count,
						env = { SNACKS_TERM_POS = "right" },
						win = { position = "right", width = 0.4 },
					})
					return
				end
				local terms = Snacks.terminal.list()
				local right_visible = false
				local used = {}
				for _, t in ipairs(terms) do
					local info = vim.b[t.buf] and vim.b[t.buf].snacks_terminal
					if info and info.env and info.env.SNACKS_TERM_POS == "right" and info.id then
						used[info.id] = t
					end
					if t:win_valid() and t.opts.position == "right" then
						right_visible = true
					end
				end
				if not right_visible then
					for id = 1, 20 do
						if used[id] then
							used[id]:show():focus()
							return
						end
					end
					Snacks.terminal.open(nil, {
						count = 1,
						env = { SNACKS_TERM_POS = "right" },
						win = { position = "right", width = 0.4 },
					})
					return
				end
				local next_id = 1
				while used[next_id] do
					next_id = next_id + 1
				end
				Snacks.terminal.open(nil, {
					count = next_id,
					env = { SNACKS_TERM_POS = "right" },
					win = { position = "right", width = 0.4 },
				})
			end,
			desc = "Terminal Vertical ( Open / Split )",
		},
		{
			"<leader>tf",
			function()
				Snacks.terminal.toggle(nil, {
					count = vim.v.count1,
					env = { SNACKS_TERM_POS = "float" },
					win = {
						position = "float",
						border = "rounded",
						width = 0.85,
						height = 0.85,
					},
				})
			end,
			desc = "Terminal Float",
		},
		{
			"<leader>tk",
			function()
				local buf = vim.api.nvim_get_current_buf()
				if vim.bo[buf].buftype == "terminal" then
					vim.api.nvim_buf_delete(buf, { force = true })
					return
				end
				local terms = Snacks.terminal.list()
				if #terms > 0 then
					local target = terms[#terms]
					if target.buf and vim.api.nvim_buf_is_valid(target.buf) then
						vim.api.nvim_buf_delete(target.buf, { force = true })
					end
				else
					Snacks.notify.info("No active terminal buffers")
				end
			end,
			mode = { "n", "t" },
			desc = "Kill Current/Last Terminal Buffer",
		},
		{
			"<leader>tK",
			function()
				local count = 0
				for _, buf in ipairs(vim.api.nvim_list_bufs()) do
					if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buftype == "terminal" then
						pcall(vim.api.nvim_buf_delete, buf, { force = true })
						count = count + 1
					end
				end
				Snacks.notify.info(("Killed %d terminal buffer(s)"):format(count))
			end,
			desc = "Kill All Terminal Buffers",
		},
	},
}
