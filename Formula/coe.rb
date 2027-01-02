class Coe < Formula
  desc "TCP socket tool for interactive server/client testing"
  homepage "https://github.com/yutat23/coe"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yutat23/coe/releases/download/v0.2.0/coe-darwin-arm64"
      sha256 "92cc7e099f2e743bf67122be6e27230823f01510b11bb85aa8e13e45f0f56efe"
    end
    on_intel do
      url "https://github.com/yutat23/coe/releases/download/v0.2.0/coe-darwin-amd64"
      sha256 "d9b4e4be141cc1b4caddfea3a9bd821994a4233685476a5dba6424fb613570d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yutat23/coe/releases/download/v0.2.0/coe-linux-arm64"
      sha256 "a8c4092b147bb824acecd41b8194af3dad15b27113c1f59de3a81500bb33b1bc"
    end
    on_intel do
      url "https://github.com/yutat23/coe/releases/download/v0.2.0/coe-linux-amd64"
      sha256 "95b26baf99365baa09b4abce894d185c7fd5fa266def27501b877935a228d323"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    binary = "coe-#{os}-#{arch}"
    chmod "+x", binary
    bin.install binary => "coe"
  end

  test do
    assert_match "coe #{version}", shell_output("#{bin}/coe --version")
  end
end
