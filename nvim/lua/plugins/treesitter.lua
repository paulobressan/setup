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
  "aiken",
}

-- Parsers nvim-treesitter does not ship itself. Queries come from the grammar
-- repo rather than nvim-treesitter's runtime, so pin a revision to keep the
-- parser and its queries in sync.
local extra_parsers = {
  aiken = {
    install_info = {
      url = "https://github.com/aiken-lang/tree-sitter-aiken",
      revision = "229c5fa484468e0fd13f6264710a7f6cbb7436f1",
      queries = "queries",
    },
    tier = 3,
  },
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    local nts = require("nvim-treesitter")

    -- nvim-treesitter reloads its parser table on every install/update, which
    -- drops direct edits; the TSUpdate event is the hook meant for re-adding them.
    vim.api.nvim_create_autocmd("User", {
      pattern = "TSUpdate",
      callback = function()
        local parsers = require("nvim-treesitter.parsers")
        for lang, info in pairs(extra_parsers) do
          parsers[lang] = info
        end
      end,
    })

    nts.install(ensure_installed)

    -- No dedicated mdx parser upstream; markdown covers the prose, and its
    -- html injections cover most JSX tags.
    vim.treesitter.language.register("markdown", "mdx")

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
