class Lsoff < Formula
  desc "CLI/TUI for listing listening TCP/UDP ports"
  homepage "https://github.com/yutat23/lsoff"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yutat23/lsoff/releases/download/v0.1.8/lsoff-darwin-arm64"
      sha256 "31de0992de498abe15f99ec013bebc17c923a5015d730c117c7e8963a5e43344"
    end
    on_intel do
      url "https://github.com/yutat23/lsoff/releases/download/v0.1.8/lsoff-darwin-amd64"
      sha256 "5653134fe02839943cb97096925c79e9de864529e8166041e03521cd508ba6ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yutat23/lsoff/releases/download/v0.1.8/lsoff-linux-arm64"
      sha256 "da30bad888a72ae72e469f0406f729df6f73c1735d6077cd381e073a77128ca7"
    end
    on_intel do
      url "https://github.com/yutat23/lsoff/releases/download/v0.1.8/lsoff-linux-amd64"
      sha256 "1b6971556e60bd03c9b716e14a25788d9f08ae65ba4d35a9999f2710457e947a"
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
