class Lmon < Formula
  desc "Minimal terminal monitor: ping, load average, memory, CPU temperature"
  homepage "https://github.com/martiyanov/lmon"
  version "1.56.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.56.3/lmon_darwin_amd64.tar.gz"
      sha256 "39d2fd59c7c7552e3c0e0590a69635603af7948f9329e3c181ece42f71ffcbc1"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.56.3/lmon_darwin_arm64.tar.gz"
      sha256 "1bee3d6aa2a88dac06f470b7729ee8a94e10920e383c4c918e1b981406b34d49"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/martiyanov/lmon/releases/download/v1.56.3/lmon_linux_amd64.tar.gz"
      sha256 "5b232596ba1f6e84e1bbb2072d78b5edfbedb39e7b9201ad1dfea98b45be800c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/martiyanov/lmon/releases/download/v1.56.3/lmon_linux_arm64.tar.gz"
      sha256 "e7848eef1a995030f559977dad882de13b7405ac4050a1f3b75039e7b62bcc3e"
    end
  end

  def install
    bin.install "lmon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmon --version")
  end
end
