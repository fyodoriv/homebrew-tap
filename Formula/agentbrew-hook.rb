# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.18.0/agentbrew-hook-1.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "82bb6b2ac040afa769c7366d04acee70bb2bc768b59f2a2192f502f3062768a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.18.0/agentbrew-hook-1.18.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44f204d5a7f5ac21a87dfd449fb77093be4c7e67d0eefe70da213b8cbabbf436"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
