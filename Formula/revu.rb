class Revu < Formula
  desc "Your GitHub pull requests, reviewed in the terminal"
  homepage "https://cjhwong.github.io/revu/"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.9.0/revu-aarch64-apple-darwin.tar.gz"
      sha256 "92175beec4d76fe0664e1e5e933bcd151b04cd53b63cd93a17ff285520fe9a93"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.9.0/revu-x86_64-apple-darwin.tar.gz"
      sha256 "2c2e759a6f11074c9888e9750203597d9f0f457d7a34738b92371ebf4d66521d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.9.0/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3fa605a31f25f2d12c080c31d0944f6e5a36ff40c29df06c898646776f9d699f"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.9.0/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "91b3ff646a61446a82e9c33d70746d570afa03f510db061f7c97b1a98ed57fe9"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_predicate bin/"revu", :executable?
  end
end
