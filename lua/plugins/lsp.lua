---@type table
return {
  -- Mason: менеджер LSP / форматтеров / тулзов
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = function()
      require("mason").setup()
    end,
  },

  -- Автоинсталляция серверов через mason-lspconfig
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "ts_ls",    -- вместо tsserver
          "eslint",
          "html",
          "cssls",
          "jsonls",
          "emmet_ls",
          "lua_ls",
        },
        automatic_installation = true,
      })
    end,
  },

  -- LSP-конфиг (без require('lspconfig'), только vim.lsp.config)
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      -- capabilities с учётом blink.cmp
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      local ok, blink = pcall(require, "blink.cmp")
      if ok and blink.get_lsp_capabilities then
        capabilities = blink.get_lsp_capabilities(capabilities)
      end

      -- Общий on_attach: биндим все LSP-клавиши
      local function on_attach(_, bufnr)
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, {
            noremap = true,
            silent = true,
            buffer = bufnr,
            desc = desc,
          })
        end

        -- Организовать импорты (TypeScript/JS)
        map("n", "<leader>oi", function()
            vim.lsp.buf.code_action({
            context = {
                only = {
                "source.organizeImports",
                "source.organizeImports.ts",
                },
            },
            apply = true, -- сразу применить найденный action
          })
        end, "Organize imports")

        map("n", "gd", vim.lsp.buf.definition, "Go to definition")
        map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
        map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
        map("n", "gr", vim.lsp.buf.references, "References")
        map("n", "K", vim.lsp.buf.hover, "Hover docs")
        map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
        map("n", "<leader>ca", vim.lsp.buf.code_action, "Code actions")
        map("n", "<leader>cs", vim.lsp.buf.signature_help, "Signature help")

        map("n", "[d", vim.diagnostic.goto_prev, "Prev diagnostic")
        map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")
      end

      -- Глобальные дефолты для всех LSP
      vim.lsp.config("*", {
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- TypeScript / JavaScript через ts_ls
      vim.lsp.config("ts_ls", {
        settings = {
          javascript = {
            suggest = { autoImports = true },
          },
          typescript = {
            suggest = { autoImports = true },
          },
        },
      })

      -- ESLint
      vim.lsp.config("eslint", {
        on_attach = on_attach,
        settings = {
            workingDirectory = { mode = "auto" },
        },
      })

      -- HTML
      vim.lsp.config("html", {})

      -- CSS
      vim.lsp.config("cssls", {})

      -- JSON
      vim.lsp.config("jsonls", {})

      -- Emmet (для React/TSX/HTML/CSS)
      vim.lsp.config("emmet_ls", {
        filetypes = {
          "html",
          "css",
          "scss",
          "javascriptreact",
          "typescriptreact",
          "javascript",
          "typescript",
        },
      })

      -- Lua (чтобы конфиг не ругался на vim)
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" },
            },
          },
        },
      })

      -- Включаем все нужные конфиги
      for _, server in ipairs({
        "ts_ls",
        "eslint",
        "html",
        "cssls",
        "jsonls",
        "emmet_ls",
        "lua_ls",
      }) do
        vim.lsp.enable(server)
      end
    end,
  },
}
