# Translify Homebrew tap and Scoop bucket

Homebrew formula and Scoop manifest for the [Translify CLI](https://github.com/chesterbrains/translify-cli): push, pull and publish Translify translations from your repository.

```bash
brew install chesterbrains/tap/translify

# later, to move to the newest release
brew upgrade translify
```

On Windows, with [Scoop](https://scoop.sh):

```powershell
scoop bucket add chesterbrains https://github.com/chesterbrains/homebrew-tap
scoop install chesterbrains/translify

# later, to move to the newest release
scoop update
scoop update translify
```

The formula works on macOS and Linux, arm64 and x64. The Scoop manifest installs the x64 Windows binary, which also runs on Arm Windows. Both install the standalone binary from the CLI's GitHub Release; Node is not needed.

## How the formula and the manifest are updated

`Formula/translify.rb` and `bucket/translify.json` are written by the CLI's release workflow. Do not edit them by hand: the next release overwrites them.

Both arrive together on a `bump/translify-<version>` branch. CI installs and tests them on macOS and Linux (arm64 and x64) and on Windows, and only a fully green run moves `main`, which is what Homebrew and Scoop serve. A job that went red because of a runner or a download is re-run from the Actions page; `main` keeps serving the previous version meanwhile. To point the tap at another released version (a rollback), run the `Homebrew` workflow in the CLI repository with that version: it moves the formula and the manifest together.
