# Homebrew tap for More Docks

[More Docks](https://moredocks.kitpear.com) puts a real Dock on every display of your Mac.

## Install

```sh
brew install --cask ztyqwe/tap/more-docks
```

If Homebrew says the tap is not trusted, run `brew trust --cask ztyqwe/tap/more-docks` and try again.

This installs the same notarized ZIP that the website offers.

- Apple silicon only, macOS 14.4 Sonoma or later.
- The app updates itself (menu bar icon › Check for Updates…).
- Paid app, closed source: 10-day free trial, then $14.99 once for up to 3 Macs.

## Uninstall

First choose **Show the macOS Dock** from the menu bar icon if you had hidden it. Then:

```sh
brew uninstall --cask more-docks          # removes the app
brew uninstall --zap --cask more-docks    # also moves its settings to the Trash
```

Your license and trial records are kept. macOS permissions stay listed under System Settings › Privacy & Security until you remove them there. More detail: [Restore the macOS Dock and uninstall](https://moredocks.kitpear.com/restore-dock.html).

## Help

support@kitpear.com, or [open an issue](https://github.com/ztyqwe/more-docks/issues).
