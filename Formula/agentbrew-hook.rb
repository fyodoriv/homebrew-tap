# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.0.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.7/agentbrew-hook-2.0.7-aarch64-apple-darwin.tar.gz"
      sha256 "df27d7613767f0f76f31ab8afbee5b72fedc7f79c562d419f85ef86ec2633967"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.7/agentbrew-hook-2.0.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "42e7b0a50029edd10a3293ae84a8fa0fab5696bfadc89ff39b72f607dbd2833a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
