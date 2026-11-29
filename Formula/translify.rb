class Translify < Formula
  desc "Push, pull and publish Translify translations from your repository"
  homepage "https://github.com/chesterbrains/translify-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.1/translify-darwin-arm64"
      sha256 "79301b3af43d2aad81a3fe8a9cff14a53ae4d899eaabdd0008f01eaadb022494"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.1/translify-darwin-x64"
      sha256 "38809501e21568ddeb7db11cfd6d66d1ba84c7cb7ffd095559b8a943e9bb5229"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.1/translify-linux-arm64"
      sha256 "a1bed5b128f39c83934cb583b978932501b279e4e3a2a8ded544b63ffe7cd3f2"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.1/translify-linux-x64"
      sha256 "317243911215261c00982b46b4e7d14d91730d9ed1ef9862127e2a4c9dd585ac"
    end
  end

  def install
    bin.install Dir["translify-*"].first => "translify"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/translify --version").strip
  end
end
