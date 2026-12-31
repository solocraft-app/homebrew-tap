# SoloCraft Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for [SoloCraft](https://solocraft.app/) macOS apps.

## Available Casks

| Cask | Description | Website |
| :--- | :--- | :--- |
| `arklet` | Native macOS encrypted incremental cold backups powered by unmodified `restic` | [arklet.app](https://arklet.app/) |
| `clipshot` | Zero-permission native macOS screenshot annotation editor | [github.com/addozhang/ClipShot](https://github.com/addozhang/ClipShot) |

## Installation

Install directly:

```bash
brew install --cask solocraft-app/tap/arklet
brew install --cask solocraft-app/tap/clipshot
```

> On managed Macs without admin privileges, install ClipShot directly into your user folder:
> ```bash
> brew install --cask solocraft-app/tap/clipshot --appdir=~/Applications
> ```

Or tap first, then install:

```bash
brew tap solocraft-app/tap
brew install --cask arklet
brew install --cask clipshot
```

## Updating

Arklet includes built-in Sparkle auto-updates, or you can upgrade any cask via Homebrew:

```bash
brew upgrade --cask arklet
brew upgrade --cask clipshot
```

## Uninstalling

```bash
brew uninstall --cask arklet
brew uninstall --cask clipshot
```

To also remove local configuration, caches, and preferences (for Arklet, this removes local profile metadata in `~/Library/Application Support/Arklet`, not your remote backup repositories):

```bash
brew uninstall --zap --cask arklet
brew uninstall --zap --cask clipshot
```

---

## 简体中文安装说明

通过 Homebrew 安装：

```bash
brew install --cask solocraft-app/tap/arklet
brew install --cask solocraft-app/tap/clipshot
```

无管理员权限的公司电脑可将 ClipShot 安装至用户目录：

```bash
brew install --cask solocraft-app/tap/clipshot --appdir=~/Applications
```

升级与卸载：

```bash
brew upgrade --cask arklet
brew upgrade --cask clipshot
brew uninstall --cask arklet
brew uninstall --cask clipshot
```

如需反馈问题或提交建议，请前往 [solocraft-app/arklet-feedback](https://github.com/solocraft-app/arklet-feedback) 或 [addozhang/ClipShot/issues](https://github.com/addozhang/ClipShot/issues)。
