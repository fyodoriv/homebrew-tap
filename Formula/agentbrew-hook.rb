# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.2/agentbrew-hook-2.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "92a561fd1b459a75e1f366ede8b77b66c8f5a07eb14c7ebf02f7cdbab284967d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.2/agentbrew-hook-2.0.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "852da6f1f7bfd7afd2fb1a1b320ebcc9b982eb8af2770f97668a522a756e8316"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
