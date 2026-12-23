class Lmon < Formula
  desc "Minimal terminal monitor: ping, load average, memory, CPU temperature"
  homepage "https://github.com/martiyanov/lmon"
  version "1.57.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.3/lmon_darwin_amd64.tar.gz"
      sha256 "e7492375943a0bf64db9ca14e1dab216fa461f77fc91ac68ad488c5b2c23c629"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.3/lmon_darwin_arm64.tar.gz"
      sha256 "ab4df5a0e7f55a543d5235221dd934ca59cdb12c0df11809f9e40a7619507d0c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.3/lmon_linux_amd64.tar.gz"
      sha256 "cd02af503391aea1ffc0a082e45958447baa4639c5f98073fb947da4c3afcd50"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.3/lmon_linux_arm64.tar.gz"
      sha256 "7cb1c081c0fb2924e047fd893cb8afd265e915a761c09d793296fc5edfe1784f"
    end
  end

  def install
    bin.install "lmon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmon --version")
  end
end
