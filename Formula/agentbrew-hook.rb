# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.45.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.45.1/agentbrew-hook-1.45.1-aarch64-apple-darwin.tar.gz"
      sha256 "0fbe7d19b503c6022bff2087b80664cfdc7a163ca8a55b17aa0d92c48ae1247f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.45.1/agentbrew-hook-1.45.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7f3c53df7d95f83f486ecd1dda96518fd0638198146f7ce2c439069be097f5c0"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
