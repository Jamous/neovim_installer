-- Treesitter (syntax highlighting)
return {
  "nvim-treesitter/nvim-treesitter",

  branch = "master",

  build = ":TSUpdate",

  config = function()
    local ok, configs = pcall(require, "nvim-treesitter.configs")

    if not ok then
      return
    end

    configs.setup({
      ensure_installed = {
        "lua",
        "bash",
        "go",
        "python",
        "yaml",
      },

      highlight = {
        enable = true,
      },

      indent = {
        enable = true,
      },
    })
  end,
}
