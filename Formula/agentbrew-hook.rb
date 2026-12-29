# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.4.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.8/agentbrew-hook-3.4.8-aarch64-apple-darwin.tar.gz"
      sha256 "6f4ecd746cc8cb781bb8e1e8a881640830d6f23904b6c8dc2bc90bc64de22a89"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.8/agentbrew-hook-3.4.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7786425f93a091c0060d7186596e890d4335eacb3db8091269f01f547bb1d2c2"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
