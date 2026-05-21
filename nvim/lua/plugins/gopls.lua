-- Intelegent golan lsp

return {
  "neovim/nvim-lspconfig",

  config = function()
    vim.lsp.config("gopls", {
      settings = {
        gopls = {
          analyses = {
            unusedparams = true,
          },
          staticcheck = true,
        },
      },
    })

    vim.lsp.enable("gopls")
  end,
}
