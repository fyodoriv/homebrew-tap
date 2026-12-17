# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.8/agentbrew-hook-1.9.8-aarch64-apple-darwin.tar.gz"
      sha256 "7863e576f8406ea96d85cd066e4ef0b454f03ed3c3c210aad756345b13dedea4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.8/agentbrew-hook-1.9.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e2fbe9fd869e469c4c872ed8d8ecdbffa5d689fcebaf85b816206b157cfc7ca4"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
