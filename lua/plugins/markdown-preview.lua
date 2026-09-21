return {
  {
    "iamcco/markdown-preview.nvim",
    -- 只在进入 markdown 文件或调用相关命令时才加载，加快启动速度
    ft = "markdown",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    -- build 用于自动下载/编译插件依赖（首次安装时执行）
    build = function()
      require("lazy").setup({ import = "markdown-preview" })
    end,
    -- 配置项会自动传给 require("markdown-preview").setup({...})
    opts = function()
      -- 防御性设置全局变量,确保即使插件默认值改变也不会自动开预览
      vim.g.mkdp_auto_start = 0
      vim.g.mkdp_auto_close = 1
      vim.g.mkdp_command_for_global = 0
      vim.g.mkdp_refresh_slow = 0
      return {
        -- 关键选项
        markdown_css = "",                -- 自定义 CSS，留空用默认样式
        preview_engine = {},              -- 自定义渲染引擎
        preview_file_type = {},           -- 自定义预览文件类型
        preview_theme = "",               -- 预览主题（如 "dark"/"light"）
        delimiter = "`",                  -- 代码块分隔符
        temp_file_root = "",              -- 临时文件目录
        max_file_size_for_preview = 2048,  -- 预览的最大文件大小（KB）
        -- 编辑器行为
        enable_input_content_sync = true, -- 光标移动时同步预览
        enable_sync_edit_on_preview_focus = false, -- 预览页聚焦时同步回编辑器
        -- 快捷键映射：留空，不在插件内部注册任何快捷键。
        -- 浏览器预览只通过 <leader>mp（keymaps.lua）手动开启，
        -- 避免 <C-s>/<C-p> 等常用快捷键被劫持
        map = {},
      }
    end,
  },
}
