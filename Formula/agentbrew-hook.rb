# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.6/agentbrew-hook-1.9.6-aarch64-apple-darwin.tar.gz"
      sha256 "fa29b704b1ad1ec29a8aa9e01e1ea23d93455ff0d267cfe9fd70ca4a926faf32"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.6/agentbrew-hook-1.9.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cf8b8cf6238f40c98dc011497d2367172b9bb572e983027a12d8136f0d5727d8"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
