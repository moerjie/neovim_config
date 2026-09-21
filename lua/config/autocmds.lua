-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- 关闭拼写检查。
-- LazyVim 默认在 markdown/gitcommit/text 等文件开 spell；仅删除 augroup
-- 在时序上不可靠（与上面 LazyVim 自身都注册在 VeryLazy，存在顺序问题）。
-- 这里用 FileType + vim.schedule 强制在 LazyVim 的回调之后把 spell 关闭。
pcall(vim.api.nvim_del_augroup_by_name, "lazyvim_wrap_spell")
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "text", "plaintex", "typst", "gitcommit", "markdown" },
  callback = function()
    -- spell 是 window-local 选项,这里用 schedule 延后到 LazyVim wrap_spell
    -- 之后执行,确保最后 spell = false
    vim.schedule(function()
      vim.opt_local.spell = false
    end)
  end,
})
