class Rexboard < Formula
  desc "Attention board for coding-agent panes across Rex hosts"
  homepage "https://github.com/vanducng/rexboard"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vanducng/rexboard/releases/download/v0.37.0/rexboard-v0.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "5839565e8d45c9f7bbb0a9180d9c1f06fa989e5021f821152caaee5f9c35998c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vanducng/rexboard/releases/download/v0.37.0/rexboard-v0.37.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88f4e40dc08111eccc8df314639f47b7fc9ab94b39cc6396767672a73a726b96"
    end
  end

  def install
    bin.install "rexboard"
  end

  test do
    assert_match "rexboard #{version}", shell_output("#{bin}/rexboard --version")
  end
end
