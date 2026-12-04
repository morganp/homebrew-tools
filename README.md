# Morganp Tools

## How do I install these formulae and casks?

Trust the tap once (Homebrew refuses casks from untrusted taps): `brew tap morganp/tools && brew trust morganp/tools`.

`brew install morganp/tools/<formula>` or `brew install --cask morganp/tools/<cask>`

Or `brew tap morganp/tools` and then `brew install <formula>`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "morganp/tools"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

## Formulae

- `ncdiff`
- `nc-verilog-navigate`

## Casks

- `herdr-app-browser`: the [Herdr desktop app fork with browser panes](https://github.com/morganp/herdr-app/tree/feature/webkit-pane) (Apple silicon). Conflicts with the official `herdr-app` cask; uninstall that first. Not notarized; the cask clears the quarantine flag on install.
