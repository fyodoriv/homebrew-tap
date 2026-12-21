# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.10.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.4/agentbrew-hook-1.10.4-aarch64-apple-darwin.tar.gz"
      sha256 "ff775779967c6378f3e94cdac9970301ef12ff9d94dfff21a7a6dcb8d41ac513"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.4/agentbrew-hook-1.10.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6365e49766d040a465d2a508ebefb2470ecb5afb5abebee62928ae3d7310a8bd"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
