---@type table
return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = "InsertEnter",
    config = function()
      require("blink.cmp").setup({
        appearance = {
          use_nvim_cmp_as_default = false,
          nerd_font_variant = "mono",
        },

        -- Источники: без сниппетов
        sources = {
          default = { "lsp", "path", "buffer" },
        },

        completion = {
          documentation = {
            auto_show = true,
            auto_show_delay_ms = 120,
          },
          ghost_text = { enabled = false },
          accept = {
            auto_brackets = { enabled = true },
          },
        },

        keymap = {
          preset = "enter",
          ["<C-Space>"] = { "show" },
          ["<C-e>"] = { "hide" },
          ["<Tab>"] = { "select_next", "fallback" },
          ["<S-Tab>"] = { "select_prev", "fallback" },
        },
      })
    end,
  },
}
