class Lmon < Formula
  desc "Minimal terminal monitor: ping, load average, memory, CPU temperature"
  homepage "https://github.com/martiyanov/lmon"
  version "1.57.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.0/lmon_darwin_amd64.tar.gz"
      sha256 "40ee7197fdf08c8ded463cca3fdb8c3f60a3aceb870d3d0c90c5fef634db971c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.0/lmon_darwin_arm64.tar.gz"
      sha256 "dd96acda84ef2e2fe7d099c99f8d1c1ce3a7246016dae05ae82eac79c1fd93f1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.0/lmon_linux_amd64.tar.gz"
      sha256 "2fdcd41c8e39bc547c45ba670c21531d6e7443c9489d0bf6280e259815094e5d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.0/lmon_linux_arm64.tar.gz"
      sha256 "57ea112c7c9bd383b3a0ab8d44c2344789cec5c8761d0f1c54c3f23714113fdc"
    end
  end

  def install
    bin.install "lmon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmon --version")
  end
end
