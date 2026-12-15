# homebrew-tap

Homebrew formulae and casks for [toolbox](https://github.com/WilliamThogersen/toolbox), [townhall](https://github.com/WilliamThogersen/townhall) and [lazy-disk](https://github.com/WilliamThogersen/lazy-disk).

## Formulae and casks

### toolbox

Formula for [toolbox](https://github.com/WilliamThogersen/toolbox).

```bash
brew install WilliamThogersen/tap/toolbox
```

Source: `Formula/toolbox.rb`

### townhall

Cask for [townhall](https://github.com/WilliamThogersen/townhall). Townhall is currently in alpha.

```bash
brew install --cask WilliamThogersen/tap/townhall
```

Source: `Casks/townhall.rb`

### lazy-disk

Cask for [Lazy Disk](https://github.com/WilliamThogersen/lazy-disk), a fast native disk space analyzer for macOS.

```bash
brew install --cask WilliamThogersen/tap/lazy-disk
```

Source: `Casks/lazy-disk.rb`

## Maintenance

`Formula/toolbox.rb` and `Casks/townhall.rb` are written by each project's release workflow on every version tag, and `Casks/lazy-disk.rb` by `scripts/release.sh` in lazy-disk. Don't edit them by hand.
