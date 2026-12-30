# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.10/agentbrew-hook-3.6.10-aarch64-apple-darwin.tar.gz"
      sha256 "f11145ecd1bc163dbc9f2284342e51a6725f80a5364ccf32aa64c0380b45508e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.10/agentbrew-hook-3.6.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb703f5b49825dc704e9713a54bede782e88f6764054aedd600997a25d95be1a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
