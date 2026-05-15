local max_filesize = 100 * 1024 -- 100 KB

local function is_large(buf)
  local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
  return ok and stats and stats.size > max_filesize
end

local ensure_installed = {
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
  "sql",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    local nts = require("nvim-treesitter")
    nts.install(ensure_installed)

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        if is_large(args.buf) then
          return
        end
        if not pcall(vim.treesitter.start, args.buf) then
          return
        end
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
