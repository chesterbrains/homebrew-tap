class Translify < Formula
  desc "Push, pull and publish Translify translations from your repository"
  homepage "https://github.com/chesterbrains/translify-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.16.1/translify-darwin-arm64"
      sha256 "687053670d62899b24ce2947c52f0589f52933be72b67dcb435d5054b563a1a4"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.16.1/translify-darwin-x64"
      sha256 "9fe6a9667e22701024730ecd7de70e1baeb947e4e15de2db6fdfafdf27b31844"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.16.1/translify-linux-arm64"
      sha256 "6941df842c79b218c8969f2e42478b4909cc912758587373a108039c2df9ba6c"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.16.1/translify-linux-x64"
      sha256 "5006eb617fc119c49df0a1ff03a714bc0b1efc88402be3b1caf4104bc5b41ddc"
    end
  end

  def install
    bin.install Dir["translify-*"].first => "translify"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/translify --version").strip
  end
end
