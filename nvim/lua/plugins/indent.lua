-- Indent, shows indented lines
return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  opts = {
    indent = {
      char = "|",
    },
    scope = {
      enabled = false,
    },
  },
}
