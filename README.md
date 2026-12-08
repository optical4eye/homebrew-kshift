# Homebrew tap for kshift

Install [kshift](https://github.com/optical4eye/kshift), a terminal picker for Kubernetes contexts, on Apple Silicon or Intel Macs.

```sh
brew tap optical4eye/kshift
brew install optical4eye/kshift/kshift
kshift --version
```

The formula installs the binary and shell completions for Bash, Zsh, and Fish. Run `kshift` to open the context picker.

To upgrade an existing installation, run `brew update` followed by `brew upgrade optical4eye/kshift/kshift`.

The [formula update workflow](.github/workflows/bump.yml) checks [kshift Releases](https://github.com/optical4eye/kshift/releases) every six hours. It updates the tap after verifying both macOS archives against the release checksums. Maintainers can also run the workflow manually from GitHub Actions.
