class Translify < Formula
  desc "Push, pull and publish Translify translations from your repository"
  homepage "https://github.com/chesterbrains/translify-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.3/translify-darwin-arm64"
      sha256 "42c84dd08244b42da2f548e0b2994da99840403cb8f6c18b51e0e58eafaa8cd1"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.3/translify-darwin-x64"
      sha256 "a5b17abec3e6729ffb32f045223680e60709325a9d229bf5aaa9a2e3badc677a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.3/translify-linux-arm64"
      sha256 "020bd1abd80ed6edf1dc437ed31ada34a328a5cead49b9345cc2b50bcf71187d"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.3/translify-linux-x64"
      sha256 "79b05f06cdcce2dd3b1c8c8e1faa00aaf1819119e0f3004ed215e9f8177e11ff"
    end
  end

  def install
    bin.install Dir["translify-*"].first => "translify"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/translify --version").strip
  end
end
