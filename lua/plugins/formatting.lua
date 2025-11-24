---@type table
return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    config = function()
      local conform = require("conform")

      conform.setup({
        formatters_by_ft = {
            javascript        = { "prettierd", "prettier", "eslint_d" },
            javascriptreact   = { "prettierd", "prettier", "eslint_d" },
            typescript        = { "prettierd", "prettier", "eslint_d" },
            typescriptreact   = { "prettierd", "prettier", "eslint_d" },

            json              = { "prettierd", "prettier" },
            html              = { "prettierd", "prettier" },
            css               = { "prettierd", "prettier" },
            yaml              = { "prettierd", "prettier" },
            markdown          = { "prettierd", "prettier" },
        },

        -- убираем глобальное форматирование "на любое сохранение"
        format_on_save = false,

        formatters = {
            eslint_d = {
            condition = function(ctx)
                return vim.fs.find(
                { ".eslintrc", ".eslintrc.js", ".eslintrc.cjs", ".eslintrc.json" },
                { path = ctx.filename, upward = true }
                )[1] ~= nil
            end,
            },
        },

        -- можно дать возможность прогнать и prettier, и eslint_d, если оба есть
        stop_after_first = false,
      })


      -- Шорткат на ручное форматирование
      vim.keymap.set("n", "<leader>cf", function()
        conform.format({ async = true, lsp_fallback = true })
      end, { desc = "Format file" })
    end,
  },
}
