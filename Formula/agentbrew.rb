# Written by agentbrew's release-on-need workflow. Do not edit by hand.
class Agentbrew < Formula
  desc "Sync skills, MCP servers, rules and commands across AI coding agents"
  homepage "https://github.com/fyodoriv/agentbrew"
  url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.14/agentbrew-3.8.14.tgz"
  sha256 "866737c768482b677dd48504db8019e190da5e9b4fe0a500a87da5e0edd48197"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew --version").strip
  end
end
