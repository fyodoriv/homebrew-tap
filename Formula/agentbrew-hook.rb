# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.12/agentbrew-hook-1.9.12-aarch64-apple-darwin.tar.gz"
      sha256 "83d9844b8ab6e4b869d8815d1016e10f487594bf7a52c72b1df6a34483bb73bf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.12/agentbrew-hook-1.9.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "24fac12d2825128c098343a9afa5f304f9209e018f6ef0b2f86d29036de0439a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
