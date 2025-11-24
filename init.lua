-- Лидер должен быть установлен ДО загрузки плагинов
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Базовые настройки редактора
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Плагины (lazy.nvim + всё остальное)
require("plugins.init")
