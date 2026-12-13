class Lmon < Formula
  desc "Minimal terminal monitor: ping, load average, memory, CPU temperature"
  homepage "https://github.com/martiyanov/lmon"
  version "1.57.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.1/lmon_darwin_amd64.tar.gz"
      sha256 "15d990e2d79ff148daff71e5b0cbc7d0b20a6df0bf9a229c35fe151aff00828e"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.1/lmon_darwin_arm64.tar.gz"
      sha256 "1be6f81a0146804df4925730d6dded37f9e93cff5740bf75d1f81cc4fe1e83eb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.1/lmon_linux_amd64.tar.gz"
      sha256 "73e030f69a2156634ae573bfd870c8017432b18420bf094b652bc928b485d470"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.1/lmon_linux_arm64.tar.gz"
      sha256 "68b7bacf61f20783cda6457ddbbd193cac23b76ecba33e9843c603efbae1e29f"
    end
  end

  def install
    bin.install "lmon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmon --version")
  end
end
