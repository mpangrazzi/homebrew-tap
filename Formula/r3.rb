class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.2/r3_darwin_arm64.tar.gz"
      sha256 "7606914e68f2fd90214e00ac1084543e9633e8c945974577c778f0629f0d34ca"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.2/r3_darwin_amd64.tar.gz"
      sha256 "d45b97cd9844280af461dcd7d117cb7eaf30a328ea32202ca894f253f8103ace"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.2/r3_linux_arm64.tar.gz"
      sha256 "bf1caaa0df6297c4716cbc85f2801ec5b89201040cebcff5ff669d5cf7e7fd55"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.2/r3_linux_amd64.tar.gz"
      sha256 "574fa0b5689a7308c6a11ef3538b32096911661bf89cfce17e4e50ab072a41af"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
