# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.3/agentbrew-hook-3.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "9f6d89ada7f93c92e4cb68a1e310c8dcadee180834e85f1cf98d8c38af508d97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.3/agentbrew-hook-3.9.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f694237caa2eda05f115eb1d8b7a23f4d83b229465b0f43cdf817becb819e7e4"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
