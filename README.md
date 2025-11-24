# Neovim config

Neovim-конфиг для разработки на **TypeScript / React / JavaScript**, заточенный под:
- автодополнение (LSP + blink.cmp)
- форматирование (Prettier + ESLint)
- удобную навигацию (telescope, neo-tree, bufferline)
- терминалы, git, сессии и дашборд

## Требования

- Neovim **0.11+**
- Node.js (для TS / ESLint / Prettier)
- `git`
- `ripgrep` (`rg`) — для поиска в `telescope`
- `lazy git` (опционально, но рекомендую) — для `:LazyGit`
- глобально/локально в проекте:
  - `eslint_d`
  - `prettierd` (или `prettier`)

## Установка

```bash
mv ~/.config/nvim ~/.config/nvim_backup  # если был старый конфиг
git clone git@github.com:etoyadadaya/nvim-front.git ~/.config/nvim
