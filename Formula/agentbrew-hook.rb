# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.5.2/agentbrew-hook-3.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "3f40bfabbfd791b09773f1f1f0425cd69a6f96f1233a94d3f2a3e3598500a755"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.5.2/agentbrew-hook-3.5.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25ffb20200a4311d0ea60e7fc0dadbc7e60bf4115013f32ea33adff4c18d4a4c"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
