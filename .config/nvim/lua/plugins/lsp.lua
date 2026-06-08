local servers = {
  bashls = {},
  dockerls = {},
  gopls = {
    settings = {
      gopls = {
        completeUnimported = true,
        staticcheck = false,
        usePlaceholders = true,
      },
    },
  },
  jsonls = {},
  lua_ls = {
    settings = {
      Lua = {
        diagnostics = { globals = { "vim" } },
        workspace = { checkThirdParty = false },
      },
    },
  },
  marksman = {},
  pyright = {},
  terraformls = {},
  yamlls = {
    settings = {
      yaml = {
        customTags = {
          "!And",
          "!If",
          "!Not",
          "!Equals",
          "!Or",
          "!FindInMap",
          "!Base64",
          "!Cidr",
          "!Ref",
          "!Sub",
          "!GetAtt",
          "!GetAZs",
          "!ImportValue",
          "!Select",
          "!Split",
          "!Join",
        },
        format = { enable = true },
        schemaStore = { enable = true },
      },
    },
  },
}

return {
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "neovim/nvim-lspconfig",
      "williamboman/mason.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      ensure_installed = vim.tbl_keys(servers),
      automatic_enable = true,
    },
    config = function(_, opts)
      require("mason").setup()

      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      local on_attach = function(_, bufnr)
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
        end

        map("n", "<leader>sd", vim.lsp.buf.hover, "Hover")
        map("n", "<leader>jd", vim.lsp.buf.definition, "Definition")
        map("n", "<leader>jv", function()
          vim.cmd.vsplit()
          vim.lsp.buf.definition()
        end, "Definition in vsplit")
        map("n", "<leader>jy", vim.lsp.buf.type_definition, "Type definition")
        map("n", "<leader>ji", vim.lsp.buf.implementation, "Implementation")
        map("n", "<leader>jh", vim.lsp.buf.signature_help, "Signature help")
        map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
        map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
      end

      for server, config in pairs(servers) do
        config.capabilities = capabilities
        config.on_attach = on_attach
        vim.lsp.config(server, config)
      end

      require("mason-lspconfig").setup(opts)

      if vim.fn.executable("dart") == 1 then
        vim.lsp.config("dartls", { capabilities = capabilities, on_attach = on_attach })
        vim.lsp.enable("dartls")
      end
    end,
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics" },
      { "<leader>xs", "<cmd>Trouble symbols toggle<CR>", desc = "Symbols" },
    },
    opts = {},
  },
}
