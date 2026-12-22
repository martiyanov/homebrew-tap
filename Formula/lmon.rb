class Lmon < Formula
  desc "Minimal terminal monitor: ping, load average, memory, CPU temperature"
  homepage "https://github.com/martiyanov/lmon"
  version "1.57.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.2/lmon_darwin_amd64.tar.gz"
      sha256 "a98e94a2ec3778e59128fae21c76ab1ecd71dc28c2b17370c08c74ea1b612040"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.2/lmon_darwin_arm64.tar.gz"
      sha256 "7cd92e729b047ce4c7c2683f5ce0ef8f836f7dbe07e855d1090db6979ff27d8a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.2/lmon_linux_amd64.tar.gz"
      sha256 "90aa18c613a5eaae639eed290eafcf9ed937049b16cabd288dbc06c372722e2f"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.57.2/lmon_linux_arm64.tar.gz"
      sha256 "c9f9bff1e9157663de98abf12830e7fee5fb489ca11daf560e0897824c8eea99"
    end
  end

  def install
    bin.install "lmon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmon --version")
  end
end
