# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.7/agentbrew-hook-1.9.7-aarch64-apple-darwin.tar.gz"
      sha256 "62c7c6278227a02d986cfb44f42a520bb99eabe447dfa23b29b9c4477020d9a3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.7/agentbrew-hook-1.9.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d4ffff722ff655b0bec0ab5106fc73ef24d0f6571b9b555ec3cb2cdab351765a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
