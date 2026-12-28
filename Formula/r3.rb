class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.15.0/r3_darwin_arm64.tar.gz"
      sha256 "b4b41231df450647ffb0e6f6d18154e1bc347924694fcc865462fc241c657a29"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.15.0/r3_darwin_amd64.tar.gz"
      sha256 "dd33a4630ea675dc3cd6badfb897fce483b6a6f50f8baed10339d0657f24a4db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.15.0/r3_linux_arm64.tar.gz"
      sha256 "af9d8e7545cbfc33a167e54dfef0bd7083e51ac95d9e50c11e434d1b84642b6b"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.15.0/r3_linux_amd64.tar.gz"
      sha256 "0c3441e754c121ece931ebf8e73e17ba3caed5b76a65931a875ab4cf92337ebf"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
