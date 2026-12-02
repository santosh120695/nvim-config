-- Colorscheme, loaded first so everything else inherits its highlights.
-- These overrides retain Cursor Midnight's understated UI while giving code
-- tokens more separation at a glance.
local function apply_syntax_highlights()
	local highlights = {
		-- Traditional Vim syntax groups (also used in plugin previews).
		Comment = { fg = "#7F8AA3", italic = true },
		Constant = { fg = "#EACB8D" },
		String = { fg = "#B6D891" },
		Character = { fg = "#B6D891" },
		Number = { fg = "#D3A6E8" },
		Boolean = { fg = "#EACB8D", bold = true },
		Identifier = { fg = "#E6EDF5" },
		Function = { fg = "#8FC5FF" },
		Statement = { fg = "#C9A7FF", bold = true },
		Keyword = { fg = "#C9A7FF", bold = true },
		Operator = { fg = "#91C9D8" },
		Type = { fg = "#78D6C7", bold = true },
		PreProc = { fg = "#F0A6CA" },
		Special = { fg = "#91C9D8" },

		-- Tree-sitter groups used by modern parsers.
		["@comment"] = { fg = "#7F8AA3", italic = true },
		["@constant"] = { fg = "#EACB8D" },
		["@constant.builtin"] = { fg = "#EACB8D" },
		["@string"] = { fg = "#B6D891" },
		["@string.escape"] = { fg = "#EACB8D" },
		["@string.special"] = { fg = "#91C9D8" },
		["@number"] = { fg = "#D3A6E8" },
		["@boolean"] = { fg = "#EACB8D", bold = true },
		["@function"] = { fg = "#8FC5FF" },
		["@function.builtin"] = { fg = "#8FC5FF" },
		["@function.call"] = { fg = "#8FC5FF" },
		["@constructor"] = { fg = "#78D6C7" },
		["@method.call"] = { fg = "#8FC5FF" },
		["@keyword"] = { fg = "#C9A7FF", bold = true },
		["@keyword.function"] = { fg = "#C9A7FF", bold = true },
		["@keyword.return"] = { fg = "#C9A7FF", bold = true },
		["@conditional"] = { fg = "#C9A7FF", bold = true },
		["@repeat"] = { fg = "#C9A7FF", bold = true },
		["@exception"] = { fg = "#F0A6CA", bold = true },
		["@type"] = { fg = "#78D6C7", bold = true },
		["@type.builtin"] = { fg = "#78D6C7", bold = true },
		["@property"] = { fg = "#86C5DA" },
		["@variable.member"] = { fg = "#86C5DA" },
		["@parameter"] = { fg = "#E6EDF5" },
		["@tag"] = { fg = "#F0A6CA" },
		["@tag.attribute"] = { fg = "#EACB8D" },
		["@punctuation.bracket"] = { fg = "#AAB6C9" },

		-- LSP semantic tokens take precedence over Tree-sitter in many buffers.
		["@lsp.type.function"] = { fg = "#8FC5FF" },
		["@lsp.type.method"] = { fg = "#8FC5FF" },
		["@lsp.type.type"] = { fg = "#78D6C7", bold = true },
		["@lsp.type.class"] = { fg = "#78D6C7", bold = true },
		["@lsp.type.interface"] = { fg = "#78D6C7", bold = true },
		["@lsp.type.property"] = { fg = "#86C5DA" },
		["@lsp.type.enumMember"] = { fg = "#EACB8D" },
		["@lsp.type.variable"] = { fg = "#E6EDF5" },
		["@lsp.type.parameter"] = { fg = "#E6EDF5" },
	}

	for group, options in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, options)
	end
end

-- Reapply the syntax palette if a colorscheme is changed later in a session.
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("cursor_syntax_palette", { clear = true }),
	callback = apply_syntax_highlights,
})
-- return {
--   {
--     "folke/tokyonight.nvim",
--     lazy = false,
--     priority = 1000,
--     opts = { style = "night" },
--     config = function(_, opts)
--       require("tokyonight").setup(opts)
--       vim.cmd.colorscheme("tokyonight")
--     end,
--   },
-- }
-- return {
-- 	{
-- 		"duarteocarmo/cursor-themes",
-- 		lazy = false,
-- 		priority = 1000,
-- 	},
-- }

return {
	{
		"ydkulks/cursor-dark.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("cursor-dark").setup({
				style = "dark-midnight",
				transparent = false,
				dashboard = true,
			})
			apply_syntax_highlights()
		end,
	},
}
