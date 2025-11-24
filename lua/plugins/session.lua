---@type table
return {
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    config = function()
      require("persistence").setup({
        dir = vim.fn.stdpath("state") .. "/sessions/",
        options = { "buffers", "curdir", "tabpages", "winsize" },
      })

      local map = vim.keymap.set
      local opts = { noremap = true, silent = true }

      -- Восстановить последнюю сессию
      map("n", "<leader>ql", function()
        require("persistence").load({ last = true })
      end, vim.tbl_extend("force", opts, { desc = "Restore last session" }))

      -- Восстановить сессию для текущей директории
      map("n", "<leader>qs", function()
        require("persistence").load()
      end, vim.tbl_extend("force", opts, { desc = "Restore session" }))

      -- Не сохранять текущую сессию (например, для временных каталогов)
      map("n", "<leader>qd", function()
        require("persistence").stop()
      end, vim.tbl_extend("force", opts, { desc = "Stop saving session" }))
    end,
  },
}
