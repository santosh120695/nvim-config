-- Cursor-like chrome: tabs, statusline, breadcrumbs, start page, terminal.
local palette = {
	bg = "#1E2127",
	surface = "#21252B",
	bar = "#30353F",
	fg = "#EBEEF4",
	dim = "#535D71",
	blue = "#85A4C3",
	green = "#A6BF91",
	yellow = "#EACC90",
	red = "#C06771",
	purple = "#82819F",
}

local lualine_theme = {
	normal = {
		a = { fg = palette.bg, bg = palette.blue, gui = "bold" },
		b = { fg = palette.fg, bg = palette.bar },
		c = { fg = palette.dim, bg = palette.bar },
	},
	insert = {
		a = { fg = palette.bg, bg = palette.green, gui = "bold" },
		b = { fg = palette.fg, bg = palette.bar },
		c = { fg = palette.dim, bg = palette.bar },
	},
	visual = {
		a = { fg = palette.bg, bg = palette.purple, gui = "bold" },
		b = { fg = palette.fg, bg = palette.bar },
		c = { fg = palette.dim, bg = palette.bar },
	},
	replace = {
		a = { fg = palette.bg, bg = palette.red, gui = "bold" },
		b = { fg = palette.fg, bg = palette.bar },
		c = { fg = palette.dim, bg = palette.bar },
	},
	command = {
		a = { fg = palette.bg, bg = palette.yellow, gui = "bold" },
		b = { fg = palette.fg, bg = palette.bar },
		c = { fg = palette.dim, bg = palette.bar },
	},
	inactive = {
		a = { fg = palette.dim, bg = palette.bar },
		b = { fg = palette.dim, bg = palette.bar },
		c = { fg = palette.dim, bg = palette.bar },
	},
}

return {
	-- Editor tabs (Cursor/VS Code style).
	{
		"akinsho/bufferline.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		keys = {
			{ "<S-l>", "<cmd>BufferLineCycleNext<CR>", desc = "Next tab" },
			{ "<S-h>", "<cmd>BufferLineCyclePrev<CR>", desc = "Previous tab" },
			{ "<leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "Pin tab" },
			{ "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other tabs" },
		},
		opts = {
			options = {
				mode = "buffers",
				always_show_bufferline = true,
				separator_style = "thin",
				indicator = { style = "underline" },
				show_buffer_close_icons = true,
				show_close_icon = false,
				diagnostics = "nvim_lsp",
				diagnostics_indicator = function(count, level)
					local icon = (level:match("error") and " ") or " "
					return " " .. icon .. count
				end,
				offsets = {
					{
						filetype = "NvimTree",
						text = "Explorer",
						text_align = "left",
						highlight = "Directory",
						separator = true,
					},
					{
						filetype = "toggleterm",
						text = "",
						separator = false,
					},
				},
			},
			highlights = {
				fill = { bg = palette.surface },
				background = { fg = palette.dim, bg = palette.surface },
				buffer_visible = { fg = palette.dim, bg = palette.surface },
				buffer_selected = { fg = palette.fg, bg = palette.bg, bold = true, italic = false },
				indicator_selected = { fg = palette.blue, bg = palette.bg },
				separator = { fg = palette.surface, bg = palette.surface },
				separator_selected = { fg = palette.surface, bg = palette.bg },
				separator_visible = { fg = palette.surface, bg = palette.surface },
				modified = { fg = palette.yellow, bg = palette.surface },
				modified_selected = { fg = palette.yellow, bg = palette.bg },
				close_button = { fg = palette.dim, bg = palette.surface },
				close_button_selected = { fg = palette.fg, bg = palette.bg },
				tab_close = { fg = palette.dim, bg = palette.surface },
			},
		},
	},

	-- Breadcrumbs in the winbar.
	{
		"SmiteshP/nvim-navic",
		lazy = true,
		opts = {
			highlight = true,
			separator = "  ›  ",
			depth_limit = 5,
			lsp = { auto_attach = true },
		},
	},

	-- Statusline.
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons", "SmiteshP/nvim-navic" },
		opts = {
			options = {
				theme = lualine_theme,
				globalstatus = true,
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = {
					statusline = { "dashboard", "alpha" },
					winbar = { "dashboard", "NvimTree", "toggleterm", "alpha" },
				},
			},
			sections = {
				lualine_a = { { "mode", fmt = string.lower } },
				lualine_b = { { "branch", icon = "" }, "diff" },
				lualine_c = {
					{ "filename", path = 1 },
					{ "diagnostics", sources = { "nvim_lsp" } },
				},
				lualine_x = { "encoding", "fileformat", "filetype" },
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { "filename" },
				lualine_x = { "location" },
				lualine_y = {},
				lualine_z = {},
			},
			winbar = {
				lualine_c = {
					{ "filename", path = 1, color = { fg = palette.dim, bg = palette.surface } },
					{
						function()
							local ok, navic = pcall(require, "nvim-navic")
							if ok and navic.is_available() then
								return navic.get_location()
							end
							return ""
						end,
						color = { fg = palette.dim, bg = palette.surface },
					},
				},
			},
			inactive_winbar = {
				lualine_c = { { "filename", path = 1 } },
			},
		},
	},

	-- Start page (recent files + shortcuts).
	{
		"nvimdev/dashboard-nvim",
		event = "VimEnter",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			theme = "hyper",
			config = {
				week_header = { enable = true },
				shortcut = {
					{ desc = " Files", group = "DashboardShortCut", action = "Telescope find_files", key = "f" },
					{ desc = " Grep", group = "DashboardShortCut", action = "Telescope live_grep", key = "g" },
					{ desc = " Recent", group = "DashboardShortCut", action = "Telescope oldfiles", key = "r" },
					{ desc = " Tree", group = "DashboardShortCut", action = "NvimTreeToggle", key = "e" },
					{ desc = " Lazy", group = "DashboardShortCut", action = "Lazy", key = "l" },
				},
				project = { enable = true, limit = 8 },
				mru = { limit = 10 },
				footer = { "", "Neovim  ·  Cursor-inspired" },
			},
		},
	},

	-- Integrated terminal (Ctrl+` like Cursor).
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		cmd = { "ToggleTerm", "TermExec" },
		keys = {
			{ "<C-`>", "<cmd>ToggleTerm direction=horizontal<CR>", desc = "Toggle terminal", mode = { "n", "t", "i" } },
			{ "<leader>tt", "<cmd>ToggleTerm direction=horizontal<CR>", desc = "Toggle terminal" },
			{ "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", desc = "Float terminal" },
		},
		opts = {
			size = 14,
			open_mapping = [[<C-`>]],
			shade_terminals = false,
			persist_size = true,
			direction = "horizontal",
			float_opts = { border = "rounded" },
		},
	},
}
