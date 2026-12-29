require("config.keymaps")

vim.opt.wildmenu = true
vim.opt.wildmode = { "noselect:lastused", "full" }
vim.opt.wildoptions:append("pum")

vim.api.nvim_create_autocmd("CmdlineChanged", {
  group = vim.api.nvim_create_augroup("cmdline_autocomplete", { clear = true }),
  pattern = [=[[:\/\?]]=],
  callback = function()
    vim.fn.wildtrigger()
  end,
})

vim.o.termguicolors = true
vim.o.guifont = "JetBrains Mono:h14"
vim.opt.number = true

require("config.tokyogogh-foreground").setup()

vim.diagnostic.config({
  virtual_text = {
    spacing = 2,
    prefix = "●",
  },
  signs = true,
  underline = true,
  update_in_insert = false,
})
