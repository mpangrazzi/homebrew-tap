class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.1/r3_darwin_arm64.tar.gz"
      sha256 "613fa98870942500a30c67f36fe6ad880caab16ea442d1205f6e536a48bc1544"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.1/r3_darwin_amd64.tar.gz"
      sha256 "51732391308fb3746842be8d7b33b5fe7328a1176ff2660b6a9f5ab7e5646b59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.1/r3_linux_arm64.tar.gz"
      sha256 "b52390294014cb001822dc834d0fc3827cc0fcf0102756e80388a695cf120988"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.1/r3_linux_amd64.tar.gz"
      sha256 "04e16b06c9a239619eb0d0b99a738183e8119c0958fe3e91e422faf1d30e54dc"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
