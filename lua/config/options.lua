local o = vim.opt

-- Нумерация строк
o.number = true
o.relativenumber = true

-- Индикация столбца знаков (диагностика, git и т.д.)
o.signcolumn = "yes"

-- Отступы (удобно для фронта)
o.expandtab = true   -- табы → пробелы
o.shiftwidth = 2     -- автоотступ = 2 пробела
o.tabstop = 2        -- ширина таба = 2 пробела
o.smartindent = true

-- Поиск
o.ignorecase = true
o.smartcase = true

-- Окна
o.splitright = true
o.splitbelow = true

-- Визуал
o.termguicolors = true
o.cursorline = true

-- Прочее
o.wrap = false          -- не переносить длинные строки
o.scrolloff = 4         -- отступ сверху/снизу при прокрутке
o.updatetime = 250      -- по-расторопнее для LSP/diagnostics
o.clipboard = "unnamedplus" -- использовать системный буфер обмена
