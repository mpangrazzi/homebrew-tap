class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.15.1/r3_darwin_arm64.tar.gz"
      sha256 "138e1a7fd40c89332398137f013080bf088f4d4a56a98d89638fcf0ce100872d"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.15.1/r3_darwin_amd64.tar.gz"
      sha256 "1f8985ffb48fbb08b3a4ee2fffdbd4861da47b61d10aa4d42b6767ce6df55938"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.15.1/r3_linux_arm64.tar.gz"
      sha256 "446c11b965e4f2941dbe4ce0aa36eece6fe0c1a9d8639c5ad42f0f87fbe42378"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.15.1/r3_linux_amd64.tar.gz"
      sha256 "70938744bdd44a27579da0f8b8e1e6067b8fe74b088aad3d5467a7eb6c7f7ef4"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
