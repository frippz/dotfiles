-- Quickstart configs for Nvim LSP

-- Show the diagnostic jumped to in a float (replaces the deprecated `float` jump option)
local function open_diagnostic_float(diagnostic, bufnr)
  if diagnostic then
    vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
  end
end

return {
  "neovim/nvim-lspconfig",

  event = { "BufReadPre", "BufNewFile" },

  dependencies = {
    "saghen/blink.cmp",
  },

  keys = {
    { "<leader>ca", vim.lsp.buf.code_action, { "n", "v" }, desc = "See available code actions" },
    { "<leader>rn", vim.lsp.buf.rename, desc = "Smart rename" },
    { "<leader>d", vim.diagnostic.open_float, desc = "Show line diagnostics" },
    {
      "dp",
      function()
        vim.diagnostic.jump({ count = -1, on_jump = open_diagnostic_float })
      end,
      desc = "Go to previous diagnostic",
    },
    {
      "dn",
      function()
        vim.diagnostic.jump({ count = 1, on_jump = open_diagnostic_float })
      end,
      desc = "Go to next diagnostic",
    },
    { "<leader>rs", ":lsp restart<CR>", desc = "Restart LSP" },
  },

  config = function()
    -- capabilities from your completion plugin
    local capabilities = require("blink.cmp").get_lsp_capabilities({
      textDocument = { completion = { completionItem = { snippetSupport = false } } },
    })

    -- global defaults (applies to all servers unless overridden)
    vim.lsp.config("*", {
      capabilities = capabilities,
    })

    -- Per-server settings. Servers are installed and enabled by mason-lspconfig
    -- (see mason.lua); only the ones that need overrides are configured here.
    vim.lsp.config("emmet_language_server", {
      filetypes = { "html", "astro", "typescriptreact", "javascriptreact", "svelte" },
    })

    local cssCapabilities = vim.lsp.protocol.make_client_capabilities()
    cssCapabilities.textDocument.completion.completionItem.snippetSupport = true

    vim.lsp.config("cssls", {
      capabilities = cssCapabilities,
    })

    vim.lsp.config("stylelint_lsp", {
      filetypes = { "css", "scss" },
      settings = {
        stylelintplus = {
          autoFixOnSave = true,
          autoFixOnFormat = true,
        },
      },
    })

    -- Default root_dir already leaves Deno projects to denols
    vim.lsp.config("vtsls", {
      settings = {
        typescript = {
          referencesCodeLens = { enabled = true },
          implementationsCodeLens = { enabled = true },
        },
        javascript = {
          referencesCodeLens = { enabled = true },
        },
      },
      on_attach = function(_, bufnr)
        vim.lsp.codelens.enable(true, { bufnr = bufnr })
      end,
    })
  end,
}
