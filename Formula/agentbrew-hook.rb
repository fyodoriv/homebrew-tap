# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.5/agentbrew-hook-2.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "3a6b360125b6fc5841c57730004cf859f9ecd0c54cb8e691b189a34d01bfb933"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.5/agentbrew-hook-2.2.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9903acc48a777bd89ed12e113d7ffa303567bc2d4d821df5bfa3081723eca785"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
