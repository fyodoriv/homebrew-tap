# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.3/agentbrew-hook-2.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "fce5c0f4cda2c0a92d1db5a149181ec5c22cb23aca0a325b23487715cf23555d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.3/agentbrew-hook-2.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2a0267a1551c3f4fde88e0c76d560da1fbca1b8efa080504b4b480ee71db7950"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
