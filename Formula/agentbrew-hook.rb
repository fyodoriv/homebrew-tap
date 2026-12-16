# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.3/agentbrew-hook-1.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "0edea680b8014012f3b88bcc0ea2f1575fb83a5f4bce77c758ce9df0b43be6ac"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.3/agentbrew-hook-1.5.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7610a86833ed1ed634eb3999b36cc42912d514c51e1e15fcf91ab3aeae6eb4ef"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
