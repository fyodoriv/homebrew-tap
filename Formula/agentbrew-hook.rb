# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.3.0/agentbrew-hook-2.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "388aefed637a81deea53ff2c120d30b67a68c7698fa8042b8944dd306ecd75d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.3.0/agentbrew-hook-2.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f956785f44801a73329435834bda267a3407ba5bd47de001689f26f97d8160cf"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
