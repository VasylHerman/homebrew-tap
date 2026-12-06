# homebrew-tap

Homebrew formulae and casks for my macOS tools.

```sh
brew tap vasylherman/tap
brew install break-reminder
brew install --cask vhspaces
```

Bottles (prebuilt binaries) are published by the Bottle workflow for Apple Silicon on macOS 14 and
later and for Intel on macOS 15 and later, so `brew install` normally downloads instead of
compiling. Other configurations (macOS 13, Intel on 13 and 14) build from source and need current
Command Line Tools: if you see "Your Command Line Tools are too outdated", run
`softwareupdate --all --install --force` or reinstall them with `xcode-select --install`.

| Formula | Description |
| --- | --- |
| `break-reminder` | Menu bar app that counts work and rest time and reminds you to take a break. Built from source. |

| Cask | Description |
| --- | --- |
| `vhspaces` | [VHSpaces](https://vasylherman.github.io/VHSpaces/): i3-style tiling window manager for macOS 15+. Prebuilt universal app from [GitHub Releases](https://github.com/VasylHerman/VHSpaces/releases). |
