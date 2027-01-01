class R3 < Formula
  desc "Review GitHub pull requests by intent in your terminal"
  homepage "https://github.com/mpangrazzi/r3"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.3/r3_darwin_arm64.tar.gz"
      sha256 "2b3d50785d9592bf1ead37df65e96c329b9d2f764c9e0232fb8eaf8534d8ced7"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.3/r3_darwin_amd64.tar.gz"
      sha256 "9551adb735f466b5654e27729bde79ca93b977d9f0225814f3fb017d45632d91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.3/r3_linux_arm64.tar.gz"
      sha256 "86d2bcdfa45ec63194428152e9b903684a3184e14462171cd013efe3307cf26e"
    end
    on_intel do
      url "https://github.com/mpangrazzi/r3/releases/download/v0.18.3/r3_linux_amd64.tar.gz"
      sha256 "5fa2af7220c2611c6e34147c62374a7577ca3c3194c88f3ad702b873819c4f03"
    end
  end

  def install
    bin.install "r3"
  end

  test do
    assert_match "usage: r3", shell_output("#{bin}/r3 --help 2>&1")
  end
end
