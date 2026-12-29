vim.opt.backspace = "2"
vim.opt.showcmd = true
vim.opt.laststatus = 3
vim.opt.showtabline = 0
vim.opt.display:append("msgsep")
vim.opt.autowrite = true
vim.opt.cursorline = true
vim.opt.autoread = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.shiftround = true
vim.opt.expandtab = false

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<C-Down>", ":m .+1<CR>==")
vim.keymap.set("n", "<C-Up>", ":m .-2<CR>==")
vim.keymap.set("n", "<C-j>", function()
  require("neoscroll").ctrl_d({ duration = 250, info = "center" })
end)
vim.keymap.set("n", "<C-k>", function()
  require("neoscroll").ctrl_u({ duration = 250, info = "center" })
end)
vim.keymap.set("i", "jj", "<Esc>")
