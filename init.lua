require('plugins.theme-everforest')
require('plugins.lualine')
require('plugins.nvim-tree')
require('plugins.lsp')
require('plugins.autocomplete')
require('plugins.markdown-preview')
require('plugins.linter')
require('plugins.blink')
require('config.keymap')
require('config.setups')

vim.pack.add({
  "https://github.com/junegunn/fzf",
  "https://github.com/junegunn/fzf.vim",
})

