class Homo < Formula
  desc "Native macOS Markdown viewer with live streaming"
  homepage "https://github.com/CJHwong/rs-homo"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/CJHwong/rs-homo/releases/download/v0.5.0/homo-macos-arm64"
      sha256 "a2d2507ade2d5cfeb50f5e0e5bf648ec8bed5b5ff271916e81a3769c270f494e"
    end
    on_intel do
      url "https://github.com/CJHwong/rs-homo/releases/download/v0.5.0/homo-macos-amd64"
      sha256 "5e5fbb5f5f1becc3d62d9d40e14678a5df4bf488fba3c24c5386e35d6b27d4f1"
    end
  end

  def install
    bin.install Dir["homo-macos-*"].first => "homo"
  end

  test do
    # A missing file exits before any window opens, so this runs headless.
    assert_match "no such file", shell_output("#{bin}/homo #{testpath}/missing.md 2>&1", 1)
  end
end
