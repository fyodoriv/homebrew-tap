# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.0.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.6/agentbrew-hook-2.0.6-aarch64-apple-darwin.tar.gz"
      sha256 "46b5e8456e54cba9d3c79d1d2bc854f49097538879d87c73e9e6c4b7ac324578"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.6/agentbrew-hook-2.0.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f53ae9d2f150af718ad269d190b5a6d768f6912b97dc4a1b23915a7babc13bf0"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
