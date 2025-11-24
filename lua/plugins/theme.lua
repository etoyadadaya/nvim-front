---@type table
return {
  {
    "rebelot/kanagawa.nvim",
    priority = 1000, -- загрузить пораньше
    config = function()
      require("kanagawa").setup({
        compile = false,
        theme = "wave", -- варианты: wave, dragon, lotus
        transparent = false,
      })
      vim.cmd.colorscheme("kanagawa")
    end,
  },
}
