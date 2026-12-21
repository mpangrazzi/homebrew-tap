class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  version "0.10.0"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.10.0/r3_darwin_arm64.tar.gz"
      sha256 "8fc16e08688964ee8ec57add0c536b57fb9ea62df4703856d6016507228036d0"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.10.0/r3_darwin_amd64.tar.gz"
      sha256 "2d7d8f4c4059ee5e09af833f6e0cb137703c89203dbe3b5e17f6877f0d51bc7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.10.0/r3_linux_arm64.tar.gz"
      sha256 "f5a447c4485bdaf0f0cd48e3488d923ddf734769747a422a723642a0cf49fd7a"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.10.0/r3_linux_amd64.tar.gz"
      sha256 "9b56a107f5cd4ac0c8363ebd8a660e18e5d54294bfdc8ed6a5d49656c5de0952"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
