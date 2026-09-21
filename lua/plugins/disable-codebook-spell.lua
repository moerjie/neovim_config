return {
  -- 关闭 Codebook LSP 在 prose 文件中的拼写诊断.
  -- Codebook 是代码感知的拼写检查 LSP, 对 markdown/gitcommit/text 等开 spell check,
  -- 提示 "Possible spelling issue 'xxx'" 干扰写作, 但对 lua/python 等代码文件仍保留.
  {
    "neovim/nvim-lspconfig",
    config = function(_, opts)
      -- 用 LspAttach 拦截, 比 on_attach 更可靠 (LazyVim 会包装 on_attach).
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("codebook_spell_filter", { clear = true }),
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if not client or client.name ~= "codebook" then
            return
          end
          local buf = args.buf
          local ft = vim.bo[buf].filetype
          if vim.tbl_contains({
            "markdown", "text", "plaintex", "typst", "gitcommit",
          }, ft) then
            -- 关闭该 buffer 的所有 diagnostic 显示, 不影响代码文件
            vim.diagnostic.disable(buf)
          end
        end,
      })
    end,
  },
}
