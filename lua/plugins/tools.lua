return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        -- Python
        "pyright",
        "ruff",
        -- Terraform / OpenTofu
        "terraform-ls",
        "tflint",
        -- Go & Rust
        "gopls",
        "gofumpt",
        "goimports",
        "golangci-lint",
        "codelldb",
      })
    end,
  },
}
