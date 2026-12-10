class Translify < Formula
  desc "Push, pull and publish Translify translations from your repository"
  homepage "https://github.com/chesterbrains/translify-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.16.0/translify-darwin-arm64"
      sha256 "8759fabb34a89251c7b4f646c20e1fd8a17b5410886c860ca6db28f285d90cae"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.16.0/translify-darwin-x64"
      sha256 "504576c1faaec23f64e80bf9f1e1029830e520c61fca69a3d811aff43cc948e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.16.0/translify-linux-arm64"
      sha256 "8a53e05f7cc3b8d8b260c5e2cadc028f19e572eabfa0e831de8e3c34f78f03c5"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.16.0/translify-linux-x64"
      sha256 "e2c354d81c79e445936274dcd4500bf43c1a062a1e292a4f77715f074eefb736"
    end
  end

  def install
    bin.install Dir["translify-*"].first => "translify"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/translify --version").strip
  end
end
