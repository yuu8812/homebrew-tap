# Homebrew Tap

[ezclip](https://ezclip.dev) gives coding agents named clipboard history on your Mac.

```sh
brew install yuu8812/tap/ezclip
```

Requires an Apple Silicon Mac and Xcode Command Line Tools. Homebrew verifies the release checksum and builds from source.

```sh
brew update
brew upgrade yuu8812/tap/ezclip
brew test yuu8812/tap/ezclip
```

Use `brew uninstall yuu8812/tap/ezclip` to remove the command. Your clips stay on disk.

See [agent setup](https://github.com/yuu8812/ezclip#agent-setup) and [releases](https://github.com/yuu8812/ezclip/releases). The release workflow updates `Formula/ezclip.rb` automatically.
