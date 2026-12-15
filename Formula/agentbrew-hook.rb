# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.5/agentbrew-hook-1.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "fe2aa1f58330c22f0d9c93fa60eb9b42b5dbeac7594bad880dcd6ed58f505811"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.5/agentbrew-hook-1.1.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d57ac2316dcc4ac88c66dbc9c9789bb417462517401e1204197660a579ac3e12"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
