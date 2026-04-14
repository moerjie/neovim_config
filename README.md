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
