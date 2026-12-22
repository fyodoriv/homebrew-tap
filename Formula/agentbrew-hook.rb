# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.21.0/agentbrew-hook-1.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "ba888ca59ee45c389d24b9a5560c0801f013761d8c5324bedf583cb6075bbea3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.21.0/agentbrew-hook-1.21.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a2b222a06f80c1341f777aa8ec4b9f61ac8da89386724974aceff9eee0fc3a7b"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
