# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.9.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.7/agentbrew-hook-3.9.7-aarch64-apple-darwin.tar.gz"
      sha256 "5dfe1124d276140fc48ce474ea80caee5ce962c89ea77c1d7b0fb1bbcc20d032"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.7/agentbrew-hook-3.9.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "739d139751e02d296393c7068956a400b8d28b660e6c1e7143833cf1e0a0ad01"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
