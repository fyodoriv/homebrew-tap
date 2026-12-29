# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.2/agentbrew-hook-3.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "5596bbd4bd754cc2971be7d97bcdb8fbe3025fa613fdb6e8759a950558f40675"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.2/agentbrew-hook-3.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6659ed3a4556ee16362713b70a5f63a07d803d63a46b4e3af0c10105879236bc"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
