return {
  "rachartier/tiny-cmdline.nvim",
  enabled = vim.fn.has("nvim-0.12") == 1,
  init = function()
    if vim.fn.has("nvim-0.12") == 1 then
      vim.o.cmdheight = 0
      require("vim._core.ui2").enable({})
    end
  end,
  config = function()
    local red = "#F93943"

    local function apply_highlights()
      vim.api.nvim_set_hl(0, "TinyCmdlineNormal", { fg = red })
      vim.api.nvim_set_hl(0, "TinyCmdlineBorder", { fg = red })
    end

    apply_highlights()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("TinyCmdlineHighlights", { clear = true }),
      callback = apply_highlights,
    })

    require("tiny-cmdline").setup({})
  end,
}
