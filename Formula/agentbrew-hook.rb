# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.47.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.2/agentbrew-hook-1.47.2-aarch64-apple-darwin.tar.gz"
      sha256 "c5d9cbb88870ac900b8ea60cf657c8912e82ba45ffad2242fedb2c464cd73cde"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.2/agentbrew-hook-1.47.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "013c0fcda26139a8ca498959cf8963e70b5e661580d794dc5814dea6cbfe4d0f"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
