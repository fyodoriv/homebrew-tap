# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.36.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.36.0/agentbrew-hook-1.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "2edff1749726b86b4cc44e9d0a2c93fe5afc2090059fa52c193f0f63fddef33c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.36.0/agentbrew-hook-1.36.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "590bbe89d418475bd079fcfc39e182f505c3e2d7395812c7fcb5fcc5273243c0"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
