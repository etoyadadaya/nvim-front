local fn = vim.fn
local lazypath = fn.stdpath("data") .. "/lazy/lazy.nvim"

-- bootstrap lazy.nvim если ещё не установлен
if not vim.loop.fs_stat(lazypath) then
  fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    require("plugins.theme"),
    require("plugins.treesitter"),
    require("plugins.lsp"),
    require("plugins.completion"),
    require("plugins.formatting"),
    require("plugins.telescope"),
    require("plugins.neo-tree"),
    require("plugins.bufferline"),
    require("plugins.toggleterm"),
    require("plugins.git"),
    require("plugins.gitsigns"),
    require("plugins.statusline"),
    require("plugins.session"),
    require("plugins.dashboard"),
  },
  ui = {
    border = "rounded",
  },
})