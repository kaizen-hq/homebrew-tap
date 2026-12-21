class Board < Formula
  desc "Monitor local agents from one terminal"
  homepage "https://github.com/kaizen-hq/Kaizen.AgentBoard"
  url "https://github.com/kaizen-hq/Kaizen.AgentBoard/releases/download/v0.6.8/board-0.6.8-osx-arm64.zip"
  sha256 "b28842861597a3c110b76f27125f9a064261135d285ae919bb11b986c7fa4b99"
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
