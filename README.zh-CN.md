# homebrew-tap

[English](README.md)

面向 Apple Silicon (`arm64`) 原生 macOS 工具套件的统一 Homebrew Cask 仓库，包含 **ProcKeep**、**IconKeep** 与 **KeyWash**。

## 概览

| Cask | 应用 | 说明 |
| :--- | :--- | :--- |
| `prockeep` | `ProcKeep.app` + `prockeep` CLI | 后台服务托管、启动项守护、环境变量同步与防休眠 / 合盖保持运行 |
| `iconkeep` | `IconKeep.app` + `iconkeep` CLI | 无常驻后台的应用自定义图标持久化工具，支持 Dock 实景对比、自动圆角裁切与独立 CLI |
| `keywash` | `KeyWash.app` | 即开即锁、不常驻后台的极简键盘与屏幕清洁锁屏工具 |

## 快速开始

环境要求：macOS 14.0+，仅支持 Apple Silicon (`arm64`)。

```sh
brew tap iuhgnauh/tap
brew trust iuhgnauh/tap
brew install --cask prockeep
brew install --cask iconkeep
brew install --cask keywash
```

本仓库分发的版本使用本地 ad-hoc 签名，未经过 Apple Developer ID 公证。如果首次启动被 macOS Gatekeeper 拦截，请执行以下命令清除隔离属性，或在「系统设置 > 隐私与安全性」中选择仍要打开：

```sh
xattr -dr com.apple.quarantine /Applications/ProcKeep.app
xattr -dr com.apple.quarantine /Applications/IconKeep.app
xattr -dr com.apple.quarantine /Applications/KeyWash.app
```

## 使用

升级已安装应用，或连同 XDG 目录一并卸载：

```sh
brew upgrade --cask prockeep iconkeep keywash
brew uninstall --cask --zap prockeep
```

在对应项目发布新的 GitHub Release（`v<version>`）后更新 Cask 校验值：

```sh
./scripts/update-cask.sh prockeep 0.0.1 <64位sha256>
```

## 相关文档

- [发布流程](RELEASING.md)
- 上游项目仓库：[ProcKeep](https://github.com/iuhgnauh/prockeep)、[IconKeep](https://github.com/iuhgnauh/iconkeep)、[KeyWash](https://github.com/iuhgnauh/keywash)

## 许可证

[MITNC-1.0](LICENSE)（MIT + NO CLAUDE；禁止 Anthropic, PBC 及其关联方、人员和自动化系统以任何形式使用本代码）。
