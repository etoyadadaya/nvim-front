---@type table
return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 15,
        open_mapping = [[<c-\>]], -- можно не использовать, т.к. у нас свои keymaps на leader
        shade_terminals = true,
        direction = "horizontal",
      })

      -- удобные функции для наших хоткеев
      local Terminal = require("toggleterm.terminal").Terminal

      local float_term = Terminal:new({ direction = "float" })

      function _TOGGLE_FLOAT_TERM()
        float_term:toggle()
      end
    end,
    keys = {
      { "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Horizontal terminal" },
      { "<leader>tf", "<cmd>lua _TOGGLE_FLOAT_TERM()<cr>",        desc = "Floating terminal" },
      { "<leader>tt", "<cmd>ToggleTerm<cr>",                      desc = "Last terminal" },
    },
  },
}
