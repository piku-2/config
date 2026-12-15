-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Copy yanks to the Windows clipboard. SSH has no server clipboard, and
-- Windows Terminal accepts OSC 52 writes but does not answer reads.
-- unnamedplus would make `p` wait on that missing reply.
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("osc52_yank", { clear = true }),
  callback = function()
    if vim.v.event.operator ~= "y" or vim.v.event.regname == "_" then
      return
    end
    local ok, osc52 = pcall(require, "vim.ui.clipboard.osc52")
    if not ok then
      return
    end
    pcall(osc52.copy("+"), vim.v.event.regcontents)
  end,
})
