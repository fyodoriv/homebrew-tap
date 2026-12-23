# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.30.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.30.5/agentbrew-hook-1.30.5-aarch64-apple-darwin.tar.gz"
      sha256 "df9da3fb6ffb7c0e6f263caf4379e7c4e69ad9d2469a9401c3df9df7575fb8fa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.30.5/agentbrew-hook-1.30.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "66ba42cf595883535cb932ed4f173acf9af1a65a2243ec722bf363f75ff66ab7"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
