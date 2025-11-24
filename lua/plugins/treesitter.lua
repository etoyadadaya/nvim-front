---@type table
return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter.configs").setup({
        -- Языки, которые ставим
        ensure_installed = {
          "lua",
          "vim",
          "vimdoc",
          "bash",

          "javascript",
          "typescript",
          "tsx",

          "json",
          "html",
          "css",
          "scss",

          "markdown",
          "markdown_inline",
          "yaml",
          "toml",

          "gitignore",
          "query",
        },

        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },

        indent = {
          enable = true,
          -- если будет чудить в tsx, можно отключить:
          -- disable = { "tsx" },
        },
      })
    end,
  },
}
