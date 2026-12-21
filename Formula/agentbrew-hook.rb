# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.16.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.3/agentbrew-hook-1.16.3-aarch64-apple-darwin.tar.gz"
      sha256 "b8242ce1521d8ae37f7ea57efb1bf3234836247aa830bd9cdde31c8fa973e554"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.3/agentbrew-hook-1.16.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "84c137d8f8785be447081c6ad0238df811eef08bf753902099c289bd94767442"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
