class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.16.0/r3_darwin_arm64.tar.gz"
      sha256 "e2c9eb55f053ab1e1dd6784862e6b35df69da6d5a8406ac08c850a0d5280615a"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.16.0/r3_darwin_amd64.tar.gz"
      sha256 "2ee5a473001b9e9d2604c41294552a2df941af6ac6631e15df0ca5d84d9ee016"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.16.0/r3_linux_arm64.tar.gz"
      sha256 "c212e7c15d88c70750f363cdc9bdd680cacd55c255d4c523b68fd057f87ed018"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.16.0/r3_linux_amd64.tar.gz"
      sha256 "646a84cd130ed10b6d7b7a7b20400ac4ec20489bf6e47f18ac8f00f09000e502"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
