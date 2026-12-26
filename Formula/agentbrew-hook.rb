# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.47.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.1/agentbrew-hook-1.47.1-aarch64-apple-darwin.tar.gz"
      sha256 "2eb8d70f9823d0d520444f094cc70d2c3ba514da254436686a2099401c91b719"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.1/agentbrew-hook-1.47.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "27f465f42a72d209cf033e85cd20ad48addd14e419c4a5280986afd4be16ddfa"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
