# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.26.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.1/agentbrew-hook-1.26.1-aarch64-apple-darwin.tar.gz"
      sha256 "826b7d41126f71c2e595a87b246d9800a9317694913c790a3ecc91d633d1ebf8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.1/agentbrew-hook-1.26.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b52ee251825f5000cc945e48cd2588e5e72fc6da1cc71cef9173f49a2306c5c5"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
