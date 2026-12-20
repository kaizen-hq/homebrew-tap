# Kaizen-hq Tap

Homebrew formulae for Kaizen software.

## How do I install packages?

```sh
brew install kaizen-hq/tap/board
```

`board` is Agent Board: a terminal dashboard for monitoring local agents.
It currently ships for macOS on Apple silicon.

You can also run `brew tap kaizen-hq/tap` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "kaizen-hq/tap"
brew "board"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
