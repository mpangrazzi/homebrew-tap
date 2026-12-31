class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.0/r3_darwin_arm64.tar.gz"
      sha256 "f4c6a88a5f7a8b8e9c6eac58ed4720d0639d231666de77c9154c743a8084784d"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.0/r3_darwin_amd64.tar.gz"
      sha256 "6a2ae2d9b4a67701b1d0540d10c163a052d7a4b53347964226edced59cd4b633"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.0/r3_linux_arm64.tar.gz"
      sha256 "13ef16c419c8b8922c39a62a011af4b26f310b410dc25766d3a9e353b9dd74f2"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.0/r3_linux_amd64.tar.gz"
      sha256 "a38ad19383cbdcb9c095834539ec9b8328639b6481d180a86b46b4aa4c0cad23"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
