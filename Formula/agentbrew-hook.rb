# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.46.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.46.0/agentbrew-hook-1.46.0-aarch64-apple-darwin.tar.gz"
      sha256 "88738474fda66055d66d4691341262738f72107a8f2deccdb48076ccbb313071"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.46.0/agentbrew-hook-1.46.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "71f26f6205611aee8207dc609277470ee185893f1951277a9d1e8640a3b6f443"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
