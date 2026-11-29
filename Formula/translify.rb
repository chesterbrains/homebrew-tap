class Translify < Formula
  desc "Push, pull and publish Translify translations from your repository"
  homepage "https://github.com/chesterbrains/translify-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.2/translify-darwin-arm64"
      sha256 "475d1a77415a46deecc54a739b5294a2cd6b4251bfdc86943df5748bb5ec4d20"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.2/translify-darwin-x64"
      sha256 "cb6d7cbe328372fb25ac9f578a303b55bb22203f8292e37fcd7ce4309f04105f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.2/translify-linux-arm64"
      sha256 "6d2013184fa261ca63f5fb89112fa1bfdd4cd7466109618748b0c210f6e15a52"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.2/translify-linux-x64"
      sha256 "91182ad9aa4c75f7b72da3d4834bd22036aea1aa1124223fbf4000b68ae91245"
    end
  end

  def install
    bin.install Dir["translify-*"].first => "translify"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/translify --version").strip
  end
end
