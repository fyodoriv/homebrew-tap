# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.1/agentbrew-hook-3.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "b27f8a21327a0202c08c838b10a7e1e50540b53fb25f035154fe1d3c70691e3e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.1/agentbrew-hook-3.8.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "393ba164106d96fb7d0fb94db6d597df01f02c3821b6e5cef16daa52a29d306f"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
