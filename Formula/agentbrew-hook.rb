# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.11.0/agentbrew-hook-1.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "c3a14a3b257602b29b04d051827d8dfcfe4d26046fec5a549638cd37988001b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.11.0/agentbrew-hook-1.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e8fc581108c9712e4894e25dc156648f5447a8101b4d6b14ec865ecce736e1d0"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
