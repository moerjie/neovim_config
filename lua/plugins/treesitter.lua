return {
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      -- 修复 pnpm/npm 的 tree-sitter-cli 在 Windows 上的 ENOENT 问题：
      -- 两者的 bin/ 下都只有 .cmd 批处理 shim，vim.system (uv.spawn) 无法直接执行；
      -- npm 那份 node_modules/tree-sitter-cli/ 下有真正的 tree-sitter.exe，
      -- 把它暴露到 PATH 前面的目录即可。
      local shim_dir = vim.fn.expand("~/AppData/Local/nvim-data/bin")
      vim.fn.mkdir(shim_dir, "p")

      local shim = vim.fs.joinpath(shim_dir, "tree-sitter.exe")
      local src = vim.fs.joinpath(
        vim.fn.expand("~/AppData/Roaming/npm"),
        "node_modules/tree-sitter-cli/tree-sitter.exe"
      )
      if vim.uv.fs_stat(src) and not vim.uv.fs_stat(shim) then
        vim.uv.fs_copyfile(src, shim)
      end

      vim.env.PATH = shim_dir .. ";" .. (vim.env.PATH or "")
    end,
  },
}
