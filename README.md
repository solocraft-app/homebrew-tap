# SoloCraft Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for [SoloCraft](https://solocraft.app/) macOS apps.

## Available Casks

| Cask | Description | Website |
| :--- | :--- | :--- |
| `arklet` | Native macOS encrypted incremental cold backups powered by unmodified `restic` | [arklet.app](https://arklet.app/) |

## Installation

Install **Arklet** directly:

```bash
brew install --cask solocraft-app/tap/arklet
```

Or tap first, then install:

```bash
brew tap solocraft-app/tap
brew install --cask arklet
```

## Updating

Arklet includes built-in Sparkle auto-updates, or you can upgrade via Homebrew:

```bash
brew upgrade --cask arklet
```

## Uninstalling

```bash
brew uninstall --cask arklet
```

To also remove local configuration, caches, and preferences (note: this removes local profile metadata in `~/Library/Application Support/Arklet`, not your remote backup repositories):

```bash
brew uninstall --zap --cask arklet
```

---

## 简体中文安装说明

通过 Homebrew 安装 **Arklet**：

```bash
brew install --cask solocraft-app/tap/arklet
```

升级与卸载：

```bash
brew upgrade --cask arklet
brew uninstall --cask arklet
```

如需反馈问题或提交建议，请前往 [solocraft-app/arklet-feedback](https://github.com/solocraft-app/arklet-feedback)。
