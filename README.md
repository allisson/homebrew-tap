# Homebrew tap

Install [Readtree](https://github.com/allisson/readtree), a read-only browser for code, documentation and Git changes. It needs macOS 15 or later:

```sh
brew install --cask allisson/tap/readtree
```

Readtree is not notarized by Apple, so macOS blocks it the first time. Open it once, then go to System Settings > Privacy & Security and choose **Open Anyway**.

To update it:

```sh
brew upgrade --cask readtree
```

Report problems in the [Readtree repository](https://github.com/allisson/readtree/issues).
