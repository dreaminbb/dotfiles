return {
	"nvim-lualine/lualine.nvim",
	lazy = false,
	dependencies = { "catppuccin/nvim", "nvim-tree/nvim-web-devicons" },
	config = function()
		-- Python 仮想環境 (.venv / uv / conda) 表示コンポーネント
		local function python_venv()
			local venv = vim.env.VIRTUAL_ENV or vim.env.CONDA_DEFAULT_ENV
			if venv and venv ~= "" then
				local name = vim.fn.fnamemodify(venv, ":t")
				if name == ".venv" then
					name = vim.fn.fnamemodify(venv, ":h:t") .. "/.venv"
				end
				return " " .. name
			end
			return ""
		end

		-- アクティブな LSP サーバー名表示コンポーネント
		local function active_lsp()
			local clients = vim.lsp.get_clients({ bufnr = 0 })
			if #clients == 0 then
				return ""
			end
			local names = {}
			for _, client in ipairs(clients) do
				if client.name ~= "copilot" then
					table.insert(names, client.name)
				end
			end
			if #names == 0 then
				return ""
			end
			return " " .. table.concat(names, ",")
		end

		require("catppuccin").setup({
			flavour = "mocha",
			integrations = {
				lualine = true,
				which_key = true,
				treesitter = true,
				notify = true,
				cmp = true,
				gitsigns = true,
				telescope = true,
				mason = true,
				noice = true,
			},
		})
		require("lualine").setup({
			options = {
				theme = "catppuccin",
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
				globalstatus = true,
				disabled_filetypes = {
					statusline = { "oil", "snacks_dashboard" },
					winbar = { "oil", "snacks_dashboard" },
				},
			},
			sections = {
				lualine_a = {
					{ "mode", separator = { left = "", right = "" } },
				},
				lualine_b = {
					{ "branch", icon = "" },
					{
						"diff",
						symbols = { added = " ", modified = " ", removed = " " },
					},
					{ "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
					{
						"filename",
						file_status = true,
						path = 1, -- 相対パス表示
					},
				},
				lualine_c = {
					{
						"diagnostics",
						sources = { "nvim_diagnostic" },
						symbols = { error = " ", warn = " ", info = " ", hint = " " },
						update_in_insert = false,
						always_visible = false,
					},
				},
				lualine_x = {
					{
						python_venv,
						color = { fg = "#f9e2af", gui = "bold" },
					},
					{
						active_lsp,
						color = { fg = "#cba6f7" },
					},
				},
				lualine_y = {
					{ "encoding" },
					{
						"fileformat",
						symbols = {
							unix = "LF ", -- Docker / ラズパイ互換
							dos = "CRLF ",
							mac = "CR ",
						},
					},
				},
				lualine_z = {
					{ "location" },
					{ "progress", separator = { right = "" } },
				},
			},
		})
	end,
}
