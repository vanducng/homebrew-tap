class Rexboard < Formula
  desc "Attention board for coding-agent panes across Rex hosts"
  homepage "https://github.com/vanducng/rexboard"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vanducng/rexboard/releases/download/v0.37.1/rexboard-v0.37.1-aarch64-apple-darwin.tar.gz"
      sha256 "c393002747ae6438e21b8bd912672b531cbaf0fec698ca4dcedaa16fac219484"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vanducng/rexboard/releases/download/v0.37.1/rexboard-v0.37.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0567dc043256f9e2f2d30bff235ffb870813b73d1bbefbe047b8484ccd2fcf85"
    end
  end

  def install
    bin.install "rexboard"
  end

  test do
    assert_match "rexboard #{version}", shell_output("#{bin}/rexboard --version")
  end
end
