# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.3/agentbrew-hook-1.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "1bf331dafcec25fe1ab59ffb22b4315a426e1e182775971318364a434bff7c6b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.3/agentbrew-hook-1.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9c1420f96b055e97b1475b26f8817793555129f2a15b8a1d0ea42c1023f75a59"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
