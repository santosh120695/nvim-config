-- Treesitter: syntax highlighting, indentation, and text objects.
-- Uses the `main` branch, which is the API required for Neovim 0.11+/0.12.
-- (The old `master` branch only supports stable Neovim up to 0.11 and its
-- highlight queries error on 0.12.)
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ensure = {
        "go",
        "gomod",
        "gowork",
        "gosum",
        "javascript",
        "typescript",
        "tsx",
        "ruby",
        "python",
        "lua",
        "luadoc",
        "vim",
        "vimdoc",
        "json",
        "yaml",
        "toml",
        "html",
        "css",
        "markdown",
        "markdown_inline",
        "bash",
        "dockerfile",
        "gitignore",
        "regex",
      }

      -- Install any parsers not already present (async; no-op once installed).
      require("nvim-treesitter").install(ensure)

      -- The main branch does not auto-enable highlighting/indent. Start it
      -- when a buffer gets its filetype, is read, or becomes visible. The
      -- latter two also cover buffers that were already open when this config
      -- was reloaded (a common reason Go appeared to have no highlighting).
      local function start_treesitter(buf)
        if not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].buftype ~= "" then
          return
        end

        local ft = vim.bo[buf].filetype
        local lang = ft ~= "" and vim.treesitter.language.get_lang(ft)
        if lang and pcall(vim.treesitter.start, buf, lang) then
          -- Treesitter-based indentation (experimental on main).
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end

      vim.api.nvim_create_autocmd({ "FileType", "BufReadPost", "BufNewFile", "BufWinEnter" }, {
        group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
        callback = function(args)
          -- Filetype detection can finish just after a buffer-read event.
          vim.schedule(function()
            start_treesitter(args.buf)
          end)
        end,
      })

      -- Ensure buffers open before this plugin's setup are covered as well.
      vim.schedule(function()
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          start_treesitter(buf)
        end
      end)
    end,
  },
}
