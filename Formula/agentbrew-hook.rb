# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.7.0/agentbrew-hook-3.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e324defdb6b5d7127ea448600c815c9569c6cefb3e44a51fd87d0bddc11205e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.7.0/agentbrew-hook-3.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ea9f27456371939d977580511f61b16df983c7b0dbb62444033e7220371a3a6"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
