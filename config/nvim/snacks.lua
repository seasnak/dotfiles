return {
  "folke/snacks.nvim",
  opts = {
    terminal = { enabled = false },
  },

  keys = {
    { "<leader>ft", false },
    { "<leader>fT", false },
    { "<c-/>", false, mode = { "n", "t" } },
    { "<c-_>", false, mode = { "n", "t" } },
  },
}
