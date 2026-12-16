-- 2. Install the plugin
vim.pack.add({
  "https://github.com/sammaji/markdown-preview.nvim",
})

-- 3. Optional configuration
require("markdown-preview").setup({
	theme = "light",
})
