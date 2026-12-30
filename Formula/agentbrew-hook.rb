# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.7/agentbrew-hook-3.6.7-aarch64-apple-darwin.tar.gz"
      sha256 "f759ab1aa64a29e6ff3261600ce7da31cd49252dc7660c8c0034fb20e6656ef2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.7/agentbrew-hook-3.6.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b99c7f7170349f5e974083707dcfe4a3c45d1cda7db92594edfe60a910e79236"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
