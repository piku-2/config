-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Do not flag Japanese (or other CJK) text as spelling errors.
vim.opt.spelllang = { "en", "cjk" }

-- pynvim is installed with `uv tool` and is found as pynvim-python.
-- Neovim::Ext lives in ~/perl5 (local::lib), which system Perl does not search.
vim.g.perl_host_prog = vim.fn.expand("~/.local/bin/nvim-perl-host")
