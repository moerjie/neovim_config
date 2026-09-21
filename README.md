# 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

## 在新电脑上同步配置

### Windows

```powershell
# 1. 备份现有配置（如果存在）
Rename-Item "$env:LOCALAPPDATA\nvim" "$env:LOCALAPPDATA\nvim.bak" -ErrorAction SilentlyContinue

# 2. 克隆配置到正确路径
git clone https://github.com/moerjie/neovim_config.git "$env:LOCALAPPDATA\nvim"

# 3. 启动 Neovim，LazyVim 会自动安装插件
nvim
```

### Linux / macOS

```bash
# 1. 备份现有配置（如果存在）
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null

# 2. 克隆配置到正确路径
git clone https://github.com/moerjie/neovim_config.git ~/.config/nvim

# 3. 启动 Neovim，LazyVim 会自动安装插件
nvim
```

## 自定义快捷键

- Insert 模式下按 `jj`、`jk`、`kk` 可退出到 Normal 模式
- `<leader>mp`：手动打开/关闭 Markdown 浏览器预览（不会自动开启）
- `<leader>um`：临时开关 render-markdown.nvim（默认关闭）

## render-markdown.nvim（默认关闭）

由 `lua/plugins/disable-render-markdown.lua` 控制。默认 `enabled = false`,打开 markdown 文件不会被自动渲染。

- **临时启用当前 buffer**：`<leader>um`(由 LazyVim 通过 Snacks.toggle 注册)
- **切换回关闭**：再按一次 `<leader>um`
- **永久打开(回到 LazyVim 默认)**：删除 `lua/plugins/disable-render-markdown.lua` 整个文件,然后 `:Lazy sync`
- **彻底禁用整个插件**(连 `<leader>um` 也没了):`Lazy disable render-markdown.nvim`

> 浏览器版的预览由 `iamcco/markdown-preview.nvim` 提供,见下面章节,与 render-markdown.nvim 是两个独立功能.

## Markdown 预览（`iamcco/markdown-preview.nvim`）

**仅手动触发**。配置中已关闭所有自动打开行为：

- `g:mkdp_auto_start = 0`：进入 markdown buffer 不自动开预览
- `g:mkdp_auto_close = 1`：离开 markdown buffer 时若预览开着会自动关
- `map = {}`：不注册插件自带的 `<C-s>` / `<C-p>` 等切换键
- 命令：`MarkdownPreviewToggle` / `MarkdownPreview` / `MarkdownPreviewStop`

打开预览的唯一方式：`<leader>mp`。

## 拼写检查（Spell Check）

本配置默认**关闭**了两套拼写检查。如需打开，对应方式如下。

### 1. Vim 内置拼写（红色波浪线，`z=` 提示）

由 `lua/config/autocmds.lua` 控制。关闭策略是拦截 LazyVim 在 `markdown/gitcommit/text/plaintex/typst` 文件上的 `lazyvim_wrap_spell` 自动开启。

- 临时启用当前 buffer：在 Normal 模式 `:set spell`
- 永久关闭：再次删除 `lua/config/autocmds.lua` 中那段 `FileType` + `vim.schedule` 回调
- LazyVim 提供 `<leader>us` 一键切换 spell

### 2. Codebook LSP 拼写诊断（蓝色波浪线，`Possible spelling issue` 提示）

由 `lua/plugins/disable-codebook-spell.lua` 控制。Codebook 是 markdown/code-aware 拼写 LSP，对 prose 文件会刷"Possible spelling issue 'xxx'"。

- 临时启用当前 buffer 的 Codebook 诊断：
  ```vim
  :lua vim.diagnostic.enable(0)   " 0 是当前 buffer
  ```
- 临时禁用（再关一次）：
  ```vim
  :lua vim.diagnostic.disable(0)
  ```
- 永久开启（恢复所有 prose 文件的 Codebook 诊断）：删除 `lua/plugins/disable-codebook-spell.lua` 整个文件，然后 `:Lazy sync`
- 永久关闭 Codebook（连代码文件也关掉）：
  ```lua
  -- lua/plugins/disable-codebook.lua
  return {
    { "neovim/nvim-lspconfig", opts = { servers = { codebook = { enabled = false } } } },
  }
  ```

### 3. 加入自定义词典（Codebook 模式）

如果想让 Codebook 把某些词视为正确，写 `codebook.toml`（或 `.codebook.toml`）到仓库根目录：

```toml
words = ["lazygit", "lazyvim", "moerjie"]
flag_words = ["todo", "fixme"]  # 这些词会被当作错词高亮
ignore_patterns = ['\b[ATCG]+\b']  # 忽略正则匹配的内容
```

详细配置见 https://github.com/blopker/codebook 。
