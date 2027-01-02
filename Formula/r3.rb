class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.19.0/r3_darwin_arm64.tar.gz"
      sha256 "134d08f8b876344effd335e5125081578fdbc8f538c0fe8af63b7b12b53d374e"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.19.0/r3_darwin_amd64.tar.gz"
      sha256 "dab79b1a95d6ff424359f5ba37cd805f39a62f2d955fccb865f785e9a863f140"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.19.0/r3_linux_arm64.tar.gz"
      sha256 "2eea944787ff04d3082b56b98c2b155cd936eb12a526686ff2114ef36e9a993b"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.19.0/r3_linux_amd64.tar.gz"
      sha256 "6744ef12bfb403ed85eb3fdd623cc3c80a06e2d24506c5578a8060aee83eb25b"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
