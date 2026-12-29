# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.5/agentbrew-hook-3.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "d4c843c162f3aa49a713e3caaa86d13a133547c731367b29b8c75ae10e6919cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.5/agentbrew-hook-3.3.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5491c664cd844c756dd90351f862a08c63f2e549ecb802801cd4b078e3c2efa2"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
