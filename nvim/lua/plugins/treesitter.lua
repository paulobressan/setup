return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = {
        "rust",
        "lua",
        "typescript",
        "javascript",
        "markdown",
        "markdown_inline",
        "tsx",
        "vue",
        "html",
        "css",
        "terraform",
        "go",
        "dart",
      },

      highlight = {
        enable = true,
        use_languagetree = true,
      },

      indent = { enable = true },
    })
  end,
}
