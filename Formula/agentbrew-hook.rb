# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.22.0/agentbrew-hook-1.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "7d88165c7116d92e9d9ea42a67535ba5efc5b410e29788fba36aa7c54888661a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.22.0/agentbrew-hook-1.22.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "122c87bd2b875b8c98ca8c388194185366310883fbdfd09f81dcc5b599ad9e8a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
