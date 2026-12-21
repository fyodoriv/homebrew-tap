# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.14.1/agentbrew-hook-1.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "6907205fffd037bec27e8245a60b42627f45b2ecf17154d6236a40cb09d8962a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.14.1/agentbrew-hook-1.14.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "efdfffa7fba081a9e995a9acb7a3bff284290b1ec8d8cee8f89d538f1ee0f9ec"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
