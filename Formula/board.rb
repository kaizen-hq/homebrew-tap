class Board < Formula
  desc "Monitor local agents from one terminal"
  homepage "https://github.com/kaizen-hq/Kaizen.AgentBoard"
  url "https://github.com/kaizen-hq/Kaizen.AgentBoard/releases/download/v0.8.8/board-0.8.8-osx-arm64.zip"
  sha256 "2a1d4df76c085dbca4cefbe30b0bdcedba0de263c860df104dbed07f208c626c"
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
