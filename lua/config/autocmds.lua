local api = vim.api

-- Подсветка yank'а
api.nvim_create_autocmd("TextYankPost", {
  group = api.nvim_create_augroup("YankHighlight", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
  end,
})

-- Общие настройки диагностики
vim.diagnostic.config({
  virtual_text = {
    prefix = "●", -- можно "" если не хочешь точку в тексте
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
  },
})

-- Всплывающие окна LSP тоже с rounded-бордером
local border = "rounded"
local handlers = vim.lsp.handlers

vim.lsp.handlers["textDocument/hover"] =
  vim.lsp.with(handlers.hover, { border = border })

vim.lsp.handlers["textDocument/signatureHelp"] =
  vim.lsp.with(handlers.signature_help, { border = border })

-- Авто-показ диагностики под курсором в normal-режиме
api.nvim_create_autocmd("CursorHold", {
  group = api.nvim_create_augroup("LspDiagnosticsHover", { clear = true }),
  callback = function()
    vim.diagnostic.open_float(nil, {
      focus = false,
      scope = "cursor",
      source = "if_many",
    })
  end,
})

-- Автосохранение при потере фокуса редактором
api.nvim_create_autocmd({ "FocusLost", "VimLeavePre" }, {
  group = api.nvim_create_augroup("AutoSaveOnFocusLost", { clear = true }),
  callback = function()
    -- не трогаем спец-буферы (help, lazy и т.п.)
    if vim.bo.buftype ~= "" then return end
    if not vim.bo.modifiable or vim.bo.readonly then return end
    if vim.api.nvim_buf_get_name(0) == "" then return end

    pcall(function()
      vim.cmd("silent! write")
    end)
  end,
})
