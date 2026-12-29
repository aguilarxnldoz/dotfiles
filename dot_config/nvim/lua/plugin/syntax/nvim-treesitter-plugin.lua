local parsers = {
  "lua", "vim", "vimdoc", "javascript", "typescript", "tsx", "python",
  "html", "css", "c_sharp", "markdown", "markdown_inline",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local treesitter = require("nvim-treesitter")
    -- Put installed parsers and queries ahead of Neovim's bundled versions.
    treesitter.setup({ install_dir = vim.fn.stdpath("data") .. "/site" })
    vim.treesitter.language.register("javascript", "javascriptreact")
    vim.treesitter.language.register("tsx", "typescriptreact")
    vim.treesitter.language.register("c_sharp", "cs")
    treesitter.install(parsers)

    local function start_treesitter(event)
      local lang = vim.treesitter.language.get_lang(vim.bo[event.buf].filetype)
      if lang and vim.treesitter.language.add(lang) then
        vim.treesitter.start(event.buf)
        if vim.treesitter.query.get(lang, "indents") then
          vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end
    end

    vim.api.nvim_create_autocmd("FileType", { pattern = "*", callback = start_treesitter })
    local buffer = vim.api.nvim_get_current_buf()
    if vim.bo[buffer].filetype ~= "" then
      start_treesitter({ buf = buffer })
    end
  end,
}
