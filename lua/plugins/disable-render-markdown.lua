return {
  -- 默认关闭 render-markdown.nvim,只在使用 <leader>um 临时打开时才渲染.
  -- LazyVim 在 extras/lang/markdown.lua 里把 enabled = true (默认值) 写进 opts,
  -- 这里 lazy.nvim 会深度合并 opts,只覆盖 enabled 字段,其他
  -- (code/heading/checkbox 等) 仍用 LazyVim 的配置.<leader>um 的 Snacks.toggle
  -- 也由 LazyVim 注册,不受影响.
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      enabled = false,
    },
  },
}
