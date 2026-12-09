class Translify < Formula
  desc "Push, pull and publish Translify translations from your repository"
  homepage "https://github.com/chesterbrains/translify-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.5/translify-darwin-arm64"
      sha256 "4c7d78a1f3b1ae06ac0c482e3b3a1b422e8c55a64969e4db3afa27c4d207a143"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.5/translify-darwin-x64"
      sha256 "d37e52f3c97ba71ba5328cef6d49335b72d8477cc365276416845b470f25de9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.5/translify-linux-arm64"
      sha256 "a7984795b773b20963f585a556003612a14d1e8d14009b92d81a739c471a64d3"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.5/translify-linux-x64"
      sha256 "7ff351bdf1970b0b3dd07231c85abbd3c2ac9c17d53734d0e94cafd48ff977b4"
    end
  end

  def install
    bin.install Dir["translify-*"].first => "translify"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/translify --version").strip
  end
end
