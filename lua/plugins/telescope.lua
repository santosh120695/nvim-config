-- Telescope: fuzzy finder for files, grep, buffers, symbols, etc.
return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    event = "VeryLazy",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
        cond = function()
          return vim.fn.executable("make") == 1
        end,
      },
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          -- Telescope's previewer uses the old nvim-treesitter API (ft_to_lang,
          -- get_module, …) which the treesitter `main` branch removed. Disable
          -- treesitter in previews so it falls back to Vim's syntax highlighter.
          preview = { treesitter = false },
          prompt_prefix = "  ",
          selection_caret = "  ",
          borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
          layout_config = { horizontal = { preview_width = 0.55 } },
        },
        pickers = {
          find_files = { theme = "dropdown", previewer = false },
          buffers = { theme = "dropdown", previewer = false },
          commands = { theme = "dropdown", previewer = false },
        },
        extensions = {
          fzf = {},
        },
      })
      pcall(telescope.load_extension, "fzf")

      local builtin = require("telescope.builtin")
      local map = vim.keymap.set
      map("n", "<C-p>", builtin.find_files, { desc = "Quick open" })
      map("n", "<C-S-p>", builtin.commands, { desc = "Command palette" })
      map("n", "<leader>p", builtin.commands, { desc = "Command palette" })
      map("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
      map("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
      map("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })
      map("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })
      map("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })
      map("n", "<leader>fw", builtin.grep_string, { desc = "Grep word under cursor" })
      map("n", "<leader>fd", builtin.diagnostics, { desc = "Diagnostics" })
      map("n", "<leader>fk", builtin.keymaps, { desc = "Keymaps" })
      map("n", "<leader><leader>", builtin.buffers, { desc = "Switch buffer" })
      map("n", "<leader>/", builtin.current_buffer_fuzzy_find, { desc = "Search in buffer" })
    end,
  },
}
