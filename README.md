# plodo's Homebrew tap

[plodo](https://www.plodo.io) shows your audience's emoji reactions over your slides.

```sh
brew install plodo-io/tap/plodo
```

Apple silicon, macOS 13 or later. The app updates itself. To remove it: `brew uninstall plodo` (add `--zap` to delete its
settings too).

`bump.sh` points the cask at the latest [release](https://github.com/plodo-io/plodo/releases); a workflow runs it every six
hours. GitHub pauses scheduled workflows after 60 days without a commit: then run *bump* by hand from the Actions tab.
