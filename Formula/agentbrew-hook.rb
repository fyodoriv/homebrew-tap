# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.44.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.44.0/agentbrew-hook-1.44.0-aarch64-apple-darwin.tar.gz"
      sha256 "9f3c0db5ebbc6477be2b08152ed39eb09e978339f1dea235893f205b86f22a7d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.44.0/agentbrew-hook-1.44.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7fb2ee01fa0758cdcd8f8b28463a1edabd29ecb71af421469dcc980178dbf5ed"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
