class Lmon < Formula
  desc "Minimal terminal monitor: ping, load average, memory, CPU temperature"
  homepage "https://github.com/martiyanov/lmon"
  version "1.57.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.4/lmon_darwin_amd64.tar.gz"
      sha256 "795c60119b9890aef38941ba2dc7472e8660bb0b717a4e90ed5ecf55eee879f7"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.4/lmon_darwin_arm64.tar.gz"
      sha256 "8995348aecc7503069ff795ccbbf9c1b57bc28ea28b2a12c3b9254fd9c082b7c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.4/lmon_linux_amd64.tar.gz"
      sha256 "2664d5831d8cd987d92c082aa6088af6f8169da05233474c4e321f62ff2c21bd"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.4/lmon_linux_arm64.tar.gz"
      sha256 "4dbf66f2327e362d67bbfe319fad15b87c60e2034d3e13edab804a85cf6b2a0f"
    end
  end

  def install
    bin.install "lmon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmon --version")
  end
end
