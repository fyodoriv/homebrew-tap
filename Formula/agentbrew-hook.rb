# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.45.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.45.2/agentbrew-hook-1.45.2-aarch64-apple-darwin.tar.gz"
      sha256 "3360b7b518d36ee7424a3f9de6a395020f6f2f43ba98f3e9c4a02d7fb195816f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.45.2/agentbrew-hook-1.45.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51439be90841b89ed67a6ed84c3f0ff943949847124c8ad2f79b6ed85369d135"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
