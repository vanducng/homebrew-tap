class Rexboard < Formula
  desc "Attention board for coding-agent panes across Rex hosts"
  homepage "https://github.com/vanducng/rexboard"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vanducng/rexboard/releases/download/v0.38.0/rexboard-v0.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "6c717643c356a23117994baa948340e48a783c9d60a8d80a2d950552b8e531af"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vanducng/rexboard/releases/download/v0.38.0/rexboard-v0.38.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "850eaf7257040e674324610ab7d02b20bf606edb95a0ffdda7cba25a34caca25"
    end
  end

  def install
    bin.install "rexboard"
  end

  test do
    assert_match "rexboard #{version}", shell_output("#{bin}/rexboard --version")
  end
end
