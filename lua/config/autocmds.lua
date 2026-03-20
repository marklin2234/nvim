-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- Cython support: detect filetypes and use Python treesitter for highlighting
vim.filetype.add({
  extension = {
    pyx = "cython",
    pxd = "cython",
    pxi = "cython",
  },
})

vim.treesitter.language.register("python", "cython")
