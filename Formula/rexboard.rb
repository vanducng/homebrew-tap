class Rexboard < Formula
  desc "Attention board for coding-agent panes across Rex hosts"
  homepage "https://github.com/vanducng/rexboard"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vanducng/rexboard/releases/download/v0.36.1/rexboard-v0.36.1-aarch64-apple-darwin.tar.gz"
      sha256 "78ee5f7764c214b9cb102b2a074944eb15073976b85ba4291cd2db2b08bf1091"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vanducng/rexboard/releases/download/v0.36.1/rexboard-v0.36.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62ae935eb4bc6da7490c8afd0fbf8704b00f8f38e010707f33d9d2483f336caf"
    end
  end

  def install
    bin.install "rexboard"
  end

  test do
    assert_match "rexboard #{version}", shell_output("#{bin}/rexboard --version")
  end
end
