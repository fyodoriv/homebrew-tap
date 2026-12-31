# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.9/agentbrew-hook-3.8.9-aarch64-apple-darwin.tar.gz"
      sha256 "c6d45277b5ac363c8143bc37017cf70c534ba74e97f29af07bdf5afbbc6c9d40"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.9/agentbrew-hook-3.8.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "743815c384c20ff9866fd3a6f0d1927b7856b99fa966bb143de7abbf31d63c6f"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
