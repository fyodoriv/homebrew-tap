# Built from source. To update: push a `native-v<version>` tag in
# tasksmd/tasks.md, then change the url and sha256 here.
class TasksMd < Formula
  desc "Native checks for TASKS.md queues and task issues"
  homepage "https://github.com/tasksmd/tasks.md"
  url "https://github.com/tasksmd/tasks.md/archive/refs/tags/native-v0.1.0.tar.gz"
  sha256 "0b15db74c2008fc37d481126286be2c261acbb054c8f3f13ac83d5a9ed125b03"
  license "MIT"

  depends_on "rust" => :build

  def install
    cd "native/tasks-md" do
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_equal "tasks-md #{version}", shell_output("#{bin}/tasks-md --version").strip
    (testpath/"TASKS.md").write("# Tasks\n\n## P0\n\n## P1\n\n## P2\n\n## P3\n")
    system bin/"tasks-md", "lint", testpath/"TASKS.md"
    (testpath/"issue.md").write("### Hypothesis\n\n_No response_\n")
    shell_output("#{bin}/tasks-md check-issue #{testpath}/issue.md 2>&1", 1)
  end
end
