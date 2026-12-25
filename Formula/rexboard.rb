class Rexboard < Formula
  desc "Attention board for coding-agent panes across Rex hosts"
  homepage "https://github.com/vanducng/rexboard"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vanducng/rexboard/releases/download/v0.37.2/rexboard-v0.37.2-aarch64-apple-darwin.tar.gz"
      sha256 "680d0ac60775469950680d8f669ec1beafbb9c405c1046c23cb527d22dacb976"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vanducng/rexboard/releases/download/v0.37.2/rexboard-v0.37.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d107157222360e9f55617123fce871300961e6c996be100082e719c656f01969"
    end
  end

  def install
    bin.install "rexboard"
  end

  test do
    assert_match "rexboard #{version}", shell_output("#{bin}/rexboard --version")
  end
end
