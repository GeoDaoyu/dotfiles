-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Save changed buffers when leaving a buffer or losing focus.
-- Deliberately NOT silenced: if a write fails (file changed on disk, read-only,
-- permission), you get the error instead of silently keeping a stale buffer.
vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave" }, {
  callback = function()
    vim.cmd("wall")
  end,
})

