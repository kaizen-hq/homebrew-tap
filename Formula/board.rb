class Board < Formula
  desc "Monitor local agents from one terminal"
  homepage "https://github.com/kaizen-hq/Kaizen.AgentBoard"
  url "https://github.com/kaizen-hq/Kaizen.AgentBoard/releases/download/v0.8.6/board-0.8.6-osx-arm64.zip"
  sha256 "be9c2da4d8db9722c17301c97892a4c2ac1e6cdbcf19de3eb680c5e82a01d0ec"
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
