return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "php",
        "php_only",
        "html",
        "javascript",
        "typescript",
        "css",
        "lua",
      })
      opts.highlight = vim.tbl_deep_extend("force", opts.highlight or {}, {
        enable = true,
        -- helps with mixed PHP/HTML highlighting
        additional_vim_regex_highlighting = { "php" },
      })
      -- Enable indent so embedded HTML/CSS/JS in PHP indents correctly
      opts.indent = vim.tbl_deep_extend("force", opts.indent or {}, {
        enable = true,
      })
    end,
  },
}
