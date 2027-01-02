# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.9.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.8/agentbrew-hook-3.9.8-aarch64-apple-darwin.tar.gz"
      sha256 "6a282965f018ed71bb0787048ca6c6e5bd5f6f9e1c7fe741e028e41bda61a80f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.8/agentbrew-hook-3.9.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8067f52a59a5fd34e13986c0b71c093b44e98ec369cb795b9d17c5011a165765"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
