# Translify Homebrew tap

Homebrew formula for the [Translify CLI](https://github.com/chesterbrains/translify-cli): push, pull and publish Translify translations from your repository.

```bash
brew install chesterbrains/tap/translify

# later, to move to the newest release
brew upgrade translify
```

Works on macOS and Linux, arm64 and x64. The formula installs the standalone binary from the CLI's GitHub Release; Node is not needed.

## How the formula is updated

`Formula/translify.rb` is written by the CLI's release workflow. Do not edit it by hand: the next release overwrites it.

A new formula arrives on a `bump/translify-<version>` branch. CI installs and tests it on macOS and Linux, arm64 and x64, and only a green run moves `main`, which is what Homebrew serves. To point the tap at another released version (a rollback), run the `Homebrew` workflow in the CLI repository with that version.
