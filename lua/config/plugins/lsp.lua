return {
  {
    "neovim/nvim-lspconfig",

    dependencies = {
      "hrsh7th/nvim-cmp",
      "hrsh7th/cmp-nvim-lsp",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "stevearc/conform.nvim",
      {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
          library = {
            {
              path = "${3rd}/luv/library",
              words = { "vim%.uv" },
            },
          },
        },
      },
    },

    config = function()
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)
      -- lua_ls setup
      vim.lsp.config("lua_ls", {
        capabilities = capabilities,
        filetypes = { "lua" },

        settings = {
          Lua = {
            format = {
              enable = true,
            },
          },
        },
      })
      vim.lsp.enable("lua_ls")
      -- Rust
      vim.lsp.config("rust_analyzer", {
        capabilities = capabilities,
        cmd = { "rust-analyzer" },
        settings = {
          ["rust-analyzer"] = {
            cargo = { allFeatures = true },
            checkOnSave = true,
            check = { command = "clippy" },
          },
        },
      })
      vim.lsp.enable("rust_analyzer")

      -- C/C++
      vim.lsp.config("clangd", {
        capabilities = capabilities,
        cmd = { "clangd", "--background-index" },
        formatting = {
          command = { "clang_format" },
        },
      })
      vim.lsp.enable("clangd")

      -- Nix
      vim.lsp.config("nil_ls", {
        capabilities = capabilities,
        settings = {
          ["nil"] = {
            formatting = {
              command = { "alejandra" },
            },
          },
        },
      })
      vim.lsp.enable("nil_ls")

      -- Python
      vim.lsp.config("pyright", {
        capabilities = capabilities,
        settings = {
          python = {
            analysis = {
              typeCheckingMode = "basic",
            },
          },
        },
      })

      vim.lsp.enable("pyright")


      -- Format on save
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local client = assert(
            vim.lsp.get_client_by_id(args.data.client_id)
          )

          if not client:supports_method("textDocument/willSaveWaitUntil")
              and client:supports_method("textDocument/formatting") then
            vim.api.nvim_create_autocmd("BufWritePre", {
              buffer = args.buf,

              callback = function()
                vim.lsp.buf.format({
                  bufnr = args.buf,
                  id = client.id,
                  timeout_ms = 1000,
                })
              end,
            })
          end
        end,
      })
    end,
  },
}
