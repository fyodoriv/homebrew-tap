# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.0/agentbrew-hook-2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "a569169f051cade3b989dc6f325dc3ee364b10e870f012019027d84d1ce1a5c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.0/agentbrew-hook-2.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ace90abcea6893226f9eb932e3d75c50792addc0f9a4f29b11414ecf3c523db0"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
