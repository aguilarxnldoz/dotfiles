return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    heading = {
      backgrounds = { "Normal", "Normal", "Normal", "Normal", "Normal", "Normal" },
    },
    code = {
      disable_background = true,
      highlight = "Normal",
      highlight_border = "Normal",
      highlight_inline = "Normal",
    },
    pipe_table = {
      head = "Normal",
      row = "Normal",
    },
  },
}
