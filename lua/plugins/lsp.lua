-- LSP: Mason installs the servers, and we configure them with the native
-- vim.lsp.config / vim.lsp.enable API (Neovim 0.11+). nvim-lspconfig ships the
-- base server definitions in its `lsp/` runtime dir; we only layer settings on top.
return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      { "williamboman/mason.nvim", config = true },
      "williamboman/mason-lspconfig.nvim",
      "WhoIsSethDaniel/mason-tool-installer.nvim",
      "hrsh7th/cmp-nvim-lsp",
      { "j-hui/fidget.nvim", opts = {} }, -- LSP progress UI
    },
    config = function()
      -- Per-server settings. Keys must match nvim-lspconfig server names.
      local servers = {
        gopls = {
          settings = {
            gopls = {
              analyses = { unusedparams = true, shadow = true },
              staticcheck = true,
              gofumpt = true,
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
            },
          },
        },
        ts_ls = {}, -- typescript-language-server (JS + TS)
        eslint = {}, -- linting for JS/TS
        ruby_lsp = {}, -- Shopify's ruby-lsp (needs Ruby 3.0+)
        pyright = {}, -- Python type checking / completion
        ruff = {}, -- fast Python linter (as an LSP)
        lua_ls = {
          settings = {
            Lua = {
              workspace = { checkThirdParty = false },
              diagnostics = { globals = { "vim" } },
              telemetry = { enable = false },
              completion = { callSnippet = "Replace" },
            },
          },
        },
      }

      -- Extra CLI tools (formatters/linters) that aren't LSP servers but we
      -- still want Mason to install. Consumed by conform.nvim.
      local tools = {
        "stylua", -- Lua formatter
        "prettierd", -- JS/TS/JSON/CSS/HTML/MD formatter
        "gofumpt", -- stricter gofmt
        "goimports", -- Go imports
        "rubocop", -- Ruby formatter/linter
        -- Python formatting/import-sorting is handled by ruff (installed as a server above).
      }

      require("mason-tool-installer").setup({
        ensure_installed = vim.list_extend(vim.tbl_keys(servers), tools),
      })

      -- Advertise completion capabilities to every server.
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      vim.lsp.config("*", { capabilities = capabilities })

      -- Layer per-server settings on top of nvim-lspconfig's defaults, then
      -- enable each one. vim.lsp.enable starts the server on matching filetypes.
      for name, opts in pairs(servers) do
        if next(opts) ~= nil then
          vim.lsp.config(name, opts)
        end
      end
      vim.lsp.enable(vim.tbl_keys(servers))

      -- Buffer-local keymaps once a server attaches.
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(event)
          local buf = event.buf
          local function bmap(keys, fn, desc, mode)
            vim.keymap.set(mode or "n", keys, fn, { buffer = buf, desc = "LSP: " .. desc })
          end
          local tb = require("telescope.builtin")
          bmap("gd", tb.lsp_definitions, "Goto definition")
          bmap("gr", tb.lsp_references, "Goto references")
          bmap("gI", tb.lsp_implementations, "Goto implementation")
          bmap("gy", tb.lsp_type_definitions, "Goto type definition")
          bmap("gD", vim.lsp.buf.declaration, "Goto declaration")
          bmap("K", vim.lsp.buf.hover, "Hover docs")
          bmap("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "v" })
          bmap("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          bmap("<leader>ds", tb.lsp_document_symbols, "Document symbols")
          bmap("<leader>ws", tb.lsp_dynamic_workspace_symbols, "Workspace symbols")

          -- Toggle inlay hints if the server supports them.
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client:supports_method("textDocument/inlayHint") then
            bmap("<leader>th", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }))
            end, "Toggle inlay hints")
          end
        end,
      })

      -- Diagnostic UI.
      vim.diagnostic.config({
        severity_sort = true,
        float = { border = "rounded", source = "if_many" },
        underline = true,
        virtual_text = { spacing = 2, source = "if_many" },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN] = "",
            [vim.diagnostic.severity.INFO] = "",
            [vim.diagnostic.severity.HINT] = "",
          },
        },
      })
    end,
  },
}
