class Board < Formula
  desc "Monitor local agents from one terminal"
  homepage "https://github.com/kaizen-hq/Kaizen.AgentBoard"
  url "https://github.com/kaizen-hq/Kaizen.AgentBoard/releases/download/v0.7.5/board-0.7.5-osx-arm64.zip"
  sha256 "41f3934c8d73332681b8915d9e7b77213ebc0d6fc654db733fd1227f47f877a4"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"board"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/board --version")
  end
end
