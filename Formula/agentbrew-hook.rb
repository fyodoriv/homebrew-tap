# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.3/agentbrew-hook-3.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "a4910e3d380d5393b4578266bd830613d1f23eacff4645c8fcd9fd6d3c4302a1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.3/agentbrew-hook-3.4.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7d2a25f3749642503f2a515e802bd5f4b8e3e2de2ba0858117cd8bf33c080c5c"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
