local map = vim.keymap.set

local default_opts = { noremap = true, silent = true }

-- маленький helper: format + save (prettier + eslint_d + :w)
local function format_and_save()
  local ok, conform = pcall(require, "conform")
  if ok then
    conform.format({
      async = false,
      lsp_fallback = true,
    })
  end
  vim.cmd("write")
end

-----------------------------------------------------------------------
-- БАЗОВЫЕ КОМАНДЫ
-----------------------------------------------------------------------

-- сохранить (формат + save)
map("n", "<leader>w", format_and_save, vim.tbl_extend("force", default_opts, {
  desc = "Format & save",
}))

-- сохранить по Ctrl+S во всех режимах
map({ "n", "i", "v" }, "<C-s>", function()
  -- для спец-буферов просто :w без формата
  if vim.bo.buftype ~= "" or not vim.bo.modifiable or vim.bo.readonly then
    vim.cmd("write")
  else
    format_and_save()
  end
end, vim.tbl_extend("force", default_opts, {
  desc = "Format & save",
}))

-- выход
map("n", "<leader>q", "<cmd>q<cr>", vim.tbl_extend("force", default_opts, { desc = "Quit" }))
map("n", "<leader>Q", "<cmd>qa!<cr>", vim.tbl_extend("force", default_opts, { desc = "Quit all!" }))

-- очистить подсветку поиска
map("n", "<leader>h", "<cmd>nohlsearch<CR>", vim.tbl_extend("force", default_opts, { desc = "Clear search highlight" }))

-- вставка без замены буфера (очень удобно для замен)
map("x", "<leader>p", [["_dP]], vim.tbl_extend("force", default_opts, { desc = "Paste without overwriting yank" }))

-----------------------------------------------------------------------
-- НАВИГАЦИЯ ПО ОКНАМ
-----------------------------------------------------------------------

map("n", "<C-h>", "<C-w>h", vim.tbl_extend("force", default_opts, { desc = "Window left" }))
map("n", "<C-j>", "<C-w>j", vim.tbl_extend("force", default_opts, { desc = "Window down" }))
map("n", "<C-k>", "<C-w>k", vim.tbl_extend("force", default_opts, { desc = "Window up" }))
map("n", "<C-l>", "<C-w>l", vim.tbl_extend("force", default_opts, { desc = "Window right" }))

-----------------------------------------------------------------------
-- БУФЕРЫ / ФАЙЛЫ
-----------------------------------------------------------------------

-- быстро прыгнуть в последний файл (как Alt+Tab между двумя)
map("n", "<leader><leader>", "<C-^>", vim.tbl_extend("force", default_opts, {
  desc = "Switch to alternate file",
}))

-- закрыть текущий буфер
map("n", "<leader>x", "<cmd>bdelete<CR>", vim.tbl_extend("force", default_opts, {
  desc = "Close buffer",
}))

-- закрыть все буферы кроме текущего
map("n", "<leader>X", "<cmd>%bd|e#|bd#<CR>", vim.tbl_extend("force", default_opts, {
  desc = "Close other buffers",
}))

-- навигация по буферам (дополнительно к [b / ]b)
map("n", "<leader>bn", "<cmd>bnext<CR>", vim.tbl_extend("force", default_opts, {
  desc = "Next buffer",
}))
map("n", "<leader>bp", "<cmd>bprevious<CR>", vim.tbl_extend("force", default_opts, {
  desc = "Previous buffer",
}))

-----------------------------------------------------------------------
-- ДВИЖЕНИЕ КОДА (перенос строк)
-----------------------------------------------------------------------

-- двигать строку/выделение вверх/вниз Alt+j / Alt+k
map("n", "<A-j>", ":m .+1<CR>==", default_opts)
map("n", "<A-k>", ":m .-2<CR>==", default_opts)
map("v", "<A-j>", ":m '>+1<CR>gv=gv", default_opts)
map("v", "<A-k>", ":m '<-2<CR>gv=gv", default_opts)

-----------------------------------------------------------------------
-- ТЕРМИНАЛ
-----------------------------------------------------------------------

-- выход из терминала по Esc
map("t", "<Esc>", [[<C-\><C-n>]], default_opts)

-- навигация по окнам из терминала
map("t", "<C-h>", [[<C-\><C-n><C-w>h]], default_opts)
map("t", "<C-j>", [[<C-\><C-n><C-w>j]], default_opts)
map("t", "<C-k>", [[<C-\><C-n><C-w>k]], default_opts)
map("t", "<C-l>", [[<C-\><C-n><C-w>l]], default_opts)
