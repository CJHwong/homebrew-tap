class Homo < Formula
  desc "Native macOS Markdown viewer with live streaming"
  homepage "https://github.com/CJHwong/rs-homo"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/CJHwong/rs-homo/releases/download/v0.5.1/homo-macos-arm64"
      sha256 "bc7103536026134d49ac9f4943339561fa41f7617b7b0204b56d1cb199d54c12"
    end
    on_intel do
      url "https://github.com/CJHwong/rs-homo/releases/download/v0.5.1/homo-macos-amd64"
      sha256 "bc3f7b3d74f6007a0d9c9d45ebf784bfe8540ab9c1873dd29e7b14780686ade3"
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
