# Homebrew tap

Formulae for [Homebrew](https://brew.sh/).

| Formula | What |
|---------|------|
| `wiimms-iso-tools` | [Wiimms ISO Tools](https://github.com/travisreed-dfw/wiimms-iso-tools) (community fork): `wit`, `wwt` and `wdf` to list, verify and convert Wii and GameCube disc images, including RVZ for Dolphin |

```sh
brew install travisreed-dfw/tap/wiimms-iso-tools
```

Use the full name as shown: recent versions of Homebrew refuse the short
`brew install wiimms-iso-tools` for a tap that is only added with `brew tap`,
unless you also run `brew trust travisreed-dfw/tap`. After the install, the
short name works for `brew upgrade`, `brew info` and `brew uninstall`.

Homebrew builds the tools from source, which takes less than a minute and
needs only the Xcode command line tools.
