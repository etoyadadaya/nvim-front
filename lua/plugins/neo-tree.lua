---@type table
return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    cmd = { "Neotree" },
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle file tree" },
      { "<leader>o", "<cmd>Neotree focus<cr>", desc = "Focus file tree" },
      { "<leader>O", "<cmd>Neotree reveal<cr>", desc = "Reveal current file in tree" },
    },
    config = function()
      require("neo-tree").setup({
        window = { width = 32 },
        filesystem = {
          filtered_items = {
            visible = true,
            hide_dotfiles = false,
            hide_gitignored = false,
          },
          follow_current_file = { enabled = true },
          use_libuv_file_watcher = true,
        },
        default_component_configs = {
          git_status = {
            symbols = {
              added     = "+",
              modified  = "~",
              deleted   = "-",
              renamed   = "r",
              untracked = "?",
              ignored   = "i",
              unstaged  = "u",
              staged    = "s",
              conflict  = "c",
            },
          },
        },
      })
    end,
  },
}
