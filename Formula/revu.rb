class Revu < Formula
  desc "Your GitHub pull requests, reviewed in the terminal"
  homepage "https://cjhwong.github.io/revu/"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.8.2/revu-aarch64-apple-darwin.tar.gz"
      sha256 "3681d5b39c15b2b849dbc0b9826da5b81c26fc39b14dda7b1a68e9fa9beedaae"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.8.2/revu-x86_64-apple-darwin.tar.gz"
      sha256 "d502ac46d0eb1cc445925f5987150e3aa433550dae628c22529e69d7f5cacaba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.8.2/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3f5b09499f872985de8b5c41d8df076ced6e63712b2de1cc11b999633a7a91a5"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.8.2/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a74bdcccb44e6e6f6cfc2fa45841d3b53ceb2e21b38e2321f8d25decce1f2c9f"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_predicate bin/"revu", :executable?
  end
end
