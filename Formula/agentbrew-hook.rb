# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.30.0/agentbrew-hook-1.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "73787a458bd3fcaf92791fbea28fc8acc2694eb1c3fe1d19f30073e7c0566b95"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.30.0/agentbrew-hook-1.30.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a7eeed8aff7225c524f520c7b61056602f10997792215415ca6255f7fca36575"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
