-- Quality-of-life editor plugins: file tree, git signs, comments,
-- autopairs, and which-key hints.
return {
  -- File explorer (left sidebar, Cursor/VS Code layout).
  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeFindFile" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file tree" },
      { "<C-b>", "<cmd>NvimTreeToggle<CR>", desc = "Toggle sidebar" },
      { "<leader>o", "<cmd>NvimTreeFocus<CR>", desc = "Focus file tree" },
      { "<leader>E", "<cmd>NvimTreeFindFile<CR>", desc = "Reveal file in tree" },
    },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    init = function()
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
      -- Keep every default mapping, then add/override our own.
      on_attach = function(bufnr)
        local api = require("nvim-tree.api")
        api.config.mappings.default_on_attach(bufnr)

        local function map(lhs, action, desc)
          vim.keymap.set("n", lhs, action, {
            buffer = bufnr,
            desc = "nvim-tree: " .. desc,
            noremap = true,
            silent = true,
            nowait = true,
          })
        end

        -- Open the file under the cursor in a split.
        map("<C-v>", api.node.open.vertical, "Open: Vertical Split")
        map("<C-x>", api.node.open.horizontal, "Open: Horizontal Split")
        map("<C-t>", api.node.open.tab, "Open: New Tab")
      end,
      hijack_cursor = true,
      sort = { sorter = "name" },
      view = {
        width = 32,
        side = "left",
        signcolumn = "no",
      },
      renderer = {
        group_empty = true,
        highlight_git = true,
        indent_markers = { enable = true },
        root_folder_label = ":t",
        icons = {
          git_placement = "after",
          show = { file = true, folder = true, folder_arrow = true, git = true },
        },
      },
      filters = { dotfiles = false },
      update_focused_file = { enable = true },
      git = { enable = true, ignore = false },
      diagnostics = { enable = true, show_on_dirs = true },
      actions = { open_file = { quit_on_open = false } },
    },
  },

  -- Git signs in the gutter (VS Code-style bars).
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "▁" },
        topdelete = { text = "▔" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
    },
  },

  -- Commenting (gc / gcc).
  { "numToStr/Comment.nvim", event = "VeryLazy", opts = {} },

  -- Auto-close brackets/quotes.
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },

  -- Auto-close/rename HTML/JSX tags.
  { "windwp/nvim-ts-autotag", ft = { "html", "javascriptreact", "typescriptreact" }, opts = {} },

  -- Indentation guides.
  { "lukas-reineke/indent-blankline.nvim", event = { "BufReadPost", "BufNewFile" }, main = "ibl", opts = {} },

  -- Keybinding popup.
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {},
  },

  -- Detect indentation per file automatically.
  { "tpope/vim-sleuth" },
}
