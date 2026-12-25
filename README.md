# homebrew-tap

[xiaoxizi-lyx/cli](https://github.com/xiaoxizi-lyx/cli)（`iplark` + `IPinfo Lite` 双源对比 IP 查询 CLI）的 Homebrew Tap。

## 安装

```bash
brew install xiaoxizi-lyx/tap/ipinfo-dual
```

或者先添加 Tap 再安装：

```bash
brew tap xiaoxizi-lyx/tap
brew install ipinfo-dual
```

安装后的命令名为 `ipinfo-dual`（避免与官方 `ipinfo-cli` 提供的 `ipinfo` 冲突）。

## 使用前配置

```bash
export IPLARK_API_URL="https://your-iplark-endpoint.example.com"
export IPLARK_KEY="your_iplark_token"
export IPINFO_KEY="your_ipinfo_lite_token"
```

也可以通过 `ipinfo-dual config` 写入本地配置文件，详细说明见 [主仓库 README](https://github.com/xiaoxizi-lyx/cli#readme)。

## 更新与卸载

```bash
brew update
brew upgrade ipinfo-dual
brew uninstall ipinfo-dual
```
