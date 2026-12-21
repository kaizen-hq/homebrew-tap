class Board < Formula
  desc "Monitor local agents from one terminal"
  homepage "https://github.com/kaizen-hq/Kaizen.AgentBoard"
  url "https://github.com/kaizen-hq/Kaizen.AgentBoard/releases/download/v0.8.0/board-0.8.0-osx-arm64.zip"
  sha256 "010f306a80d1f0ad637873def90ab09b6f1dbffba9c3d3856b26dda85a1d1432"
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
