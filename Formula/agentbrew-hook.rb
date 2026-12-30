# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.3/agentbrew-hook-3.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "747ecedbeafe10247db91d28e3fc8e099d0304d5943705d1cf8ac10ca8af679d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.3/agentbrew-hook-3.8.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "614c2e5626fd01197dc75f9f809616238f92149ff83d487e7fc39a355e623431"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
