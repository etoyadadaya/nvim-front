---@type table
return {
  {
    "goolord/alpha-nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      -- Заголовок (можешь потом заменить на свой текст/логотип)
      dashboard.section.header.val = {
        " ",
        "   III  N   N III K   K DDDD  ",
        "    I   NN  N  I  K  K  D   D ",
        "    I   N N N  I  KKK   D   D ",
        "    I   N  NN  I  K  K  D   D ",
        "   III  N   N III K   K DDDD  ",
        " ",
      }

      -- Кнопки в центре
      dashboard.section.buttons.val = {
        dashboard.button("f", "  Find file",        ":Telescope find_files<CR>"),
        dashboard.button("p", "  Find project",     ":Telescope find_files cwd=.<CR>"),
        dashboard.button("r", "  Recent files",     ":Telescope oldfiles<CR>"),
        dashboard.button("e", "  Open file tree",   ":Neotree toggle<CR>"),
        dashboard.button("s", "  Restore session",  ":lua require('persistence').load()<CR>"),
        dashboard.button("c", "  Edit config",      ":edit ~/.config/nvim/init.lua<CR>"),
        dashboard.button("q", "  Quit",             ":qa<CR>"),
      }

      -- Небольшой «футер» снизу
      local version = vim.version()
      dashboard.section.footer.val = string.format(
        "Neovim %d.%d.%d",
        version.major,
        version.minor,
        version.patch
      )

      dashboard.opts.layout = {
        { type = "padding", val = 2 },
        dashboard.section.header,
        { type = "padding", val = 2 },
        dashboard.section.buttons,
        { type = "padding", val = 2 },
        dashboard.section.footer,
      }

      alpha.setup(dashboard.opts)
    end,
  },
}
