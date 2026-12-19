class Lsoff < Formula
  desc "CLI/TUI for listing listening TCP/UDP ports"
  homepage "https://github.com/yutat23/lsoff"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yutat23/lsoff/releases/download/v0.1.7/lsoff-darwin-arm64"
      sha256 "fc86be918c11d9849ae93ebb7eb8c0e4428c87fc013363d2ebbf0c21525dbf95"
    end
    on_intel do
      url "https://github.com/yutat23/lsoff/releases/download/v0.1.7/lsoff-darwin-amd64"
      sha256 "56abc3e2596c3cd54ec326c78d7c74cb21ce7e1a3f3c7d610ebed43664f6764e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yutat23/lsoff/releases/download/v0.1.7/lsoff-linux-arm64"
      sha256 "aed497ec7648fd1a672cc52796962eda0e7b99a4ebaad6d57ee1d8226849efb2"
    end
    on_intel do
      url "https://github.com/yutat23/lsoff/releases/download/v0.1.7/lsoff-linux-amd64"
      sha256 "99dba2c2453fc54e5c7fba33dcfa0846e0925a75167b0012ae76aa7ce98b5c3f"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    binary = "lsoff-#{os}-#{arch}"
    chmod "+x", binary
    bin.install binary => "lsoff"
  end

  test do
    assert_match "lsoff #{version}", shell_output("#{bin}/lsoff --version")
  end
end
