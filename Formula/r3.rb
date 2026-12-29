class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.16.1/r3_darwin_arm64.tar.gz"
      sha256 "ff139019c073e69928c6ad802f4d84449ef35be65d096e1d17aa4c8a45d9c75d"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.16.1/r3_darwin_amd64.tar.gz"
      sha256 "a4267a8a9ee0b39563072c71bc9c966ab01215651453293140775b7d9409e9fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.16.1/r3_linux_arm64.tar.gz"
      sha256 "dff95394f8bd688ab316075d6f22815952bf4d9e028ee38b4bec2b2a2c02970f"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.16.1/r3_linux_amd64.tar.gz"
      sha256 "a37bfedfa83c5369e0803a73f153722415d8219400a890a08bc3f1b0bbbb4754"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
