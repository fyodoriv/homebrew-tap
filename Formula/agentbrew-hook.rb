# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.1/agentbrew-hook-1.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "483a0d6d6f7e72fafb6e1ce2e71ed0aabfc79cd06e28491e3b55bbfea2ca224a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.1/agentbrew-hook-1.10.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dd43613d485f6b184dabc9f9101477ec9f29c252918eb70d46f33092450d9b95"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
