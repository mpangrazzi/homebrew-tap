class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.11.0/r3_darwin_arm64.tar.gz"
      sha256 "83a307789ce63046e452672853b82375a191cc1a985bd6ccf205a0488b5b1041"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.11.0/r3_darwin_amd64.tar.gz"
      sha256 "df150fa1b96af916e3e979ad83acd9641980045ec2d6bc13996612eae38809b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.11.0/r3_linux_arm64.tar.gz"
      sha256 "9dace38fec1078b85c5c6d7b300b5b07e239346475edef99f234c36f83d6b23d"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.11.0/r3_linux_amd64.tar.gz"
      sha256 "acc6cefc1d79874b48c33b6c4e1f4f0a3ddbdc39ef852089de0f7fd127eaa376"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
