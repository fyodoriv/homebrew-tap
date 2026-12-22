# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.23.0/agentbrew-hook-1.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "3765509ec1e47c4ce19ea8b7b0462d40822d51b50b223b7ab8b4dc2691ffc72b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.23.0/agentbrew-hook-1.23.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e101891cacddc02015e21ce1f6dd2eeb9375931ca53ffee4b0bf0057a8beb066"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
