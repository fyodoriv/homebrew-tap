# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.13.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.4/agentbrew-hook-1.13.4-aarch64-apple-darwin.tar.gz"
      sha256 "d8917bebf12a95fef0b16e1f05667fcabe32ee6d5fb32a5594a0badc80553450"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.4/agentbrew-hook-1.13.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d6276863b9ed5a28a1378dbafbe496d14828c082772919cca41b67a05b5b7797"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
