# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.12/agentbrew-hook-3.6.12-aarch64-apple-darwin.tar.gz"
      sha256 "1872a2a4e373059cb7dcaaea4c2385d77c800e55615e682aa138ed52732fdb05"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.12/agentbrew-hook-3.6.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "80e6d97186c73cdfb79dc595e37b57a6eb2c6bc96461f64b73eee81138429cd9"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
