class Translify < Formula
  desc "Push, pull and publish Translify translations from your repository"
  homepage "https://github.com/chesterbrains/translify-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.4/translify-darwin-arm64"
      sha256 "f340d6d562c104887ae5e9d26b3becbca14625242d038f13cc4c3fc5aa3ac083"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.4/translify-darwin-x64"
      sha256 "3bb1af5a70bc2455f62682d3e9aedd2d4eb95659bd70048740db19c661bc29fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.4/translify-linux-arm64"
      sha256 "66ce60e8b8758ec8406f3bc11dff1af79bacd68012dde1c5e29b0eef81f466ed"
    end
    on_intel do
      url "https://github.com/chesterbrains/translify-cli/releases/download/v0.15.4/translify-linux-x64"
      sha256 "8d51f618a1eca69381b8144e610fbda42ca7eb157dc9baf7083ffcdde33c8772"
    end
  end

  def install
    bin.install Dir["translify-*"].first => "translify"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/translify --version").strip
  end
end
