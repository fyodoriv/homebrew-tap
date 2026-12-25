# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.43.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.43.0/agentbrew-hook-1.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "03b99bc29ec80236c837e7ea423450112938a536024c9c9b658e5ce0ef6c02f5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.43.0/agentbrew-hook-1.43.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "16813a399bf972d9a33aa849d16c3d5037706af057270e1569f1e94a3d6a3701"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
