# Leonardo's Homebrew tap

Install [Hype for macOS](https://github.com/leo-dias/hype), the Markdown slide editor:

```sh
brew install leo-dias/tap/hype-mac
hype-mac open
```

Homebrew builds Hype locally. To add the GUI to your Applications folder:

```sh
mkdir -p ~/Applications
ln -s "$(brew --prefix hype-mac)/Hype.app" ~/Applications/Hype.app
```

Update with `brew upgrade hype-mac`. If you created the link, remove it when uninstalling.
