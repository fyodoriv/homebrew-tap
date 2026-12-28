# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.6.0/agentbrew-hook-2.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "522b027b658a6f2ab2a06b59a364675a0990f3ceed5b662416377fbc1adf0bdd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.6.0/agentbrew-hook-2.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f591d05f60f8ed5f6b9d405758ef5717f6c29a1d6e55b381fa485b6ed0645f6e"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
