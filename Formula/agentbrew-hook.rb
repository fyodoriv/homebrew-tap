# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.1/agentbrew-hook-3.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "9b425cee00a80a3004518227db1ef80ed8585d6fe23a579ed2154989dd1b1d4c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.1/agentbrew-hook-3.9.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e9420625d95cb11a6979f6373f62b986b1992b25abc6d4b2166fa488781a5666"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
