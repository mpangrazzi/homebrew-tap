class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.17.0/r3_darwin_arm64.tar.gz"
      sha256 "69033d1b79b899e996e8c6d10d4615950fba89c9496b722b732ab2e0966b006d"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.17.0/r3_darwin_amd64.tar.gz"
      sha256 "1d0d6abc039d2be10512621a47a7f9f2e167b3158442eb877e8ac441031e9f0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.17.0/r3_linux_arm64.tar.gz"
      sha256 "0a09b9e6a24a6525d99b8f8cb919d08570798719e45d76580836ee435cf218ff"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.17.0/r3_linux_amd64.tar.gz"
      sha256 "4022bc9868ddea7b55666d348a3948218d9c677a9f8bd04eb88086a673e7ac90"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
