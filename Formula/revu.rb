class Revu < Formula
  desc "Your GitHub pull requests, reviewed in the terminal"
  homepage "https://cjhwong.github.io/revu/"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.10.0/revu-aarch64-apple-darwin.tar.gz"
      sha256 "9446cb435c3aefab17db62efe838618dfc5b3a7e020513bb349cab7c5c19d00d"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.10.0/revu-x86_64-apple-darwin.tar.gz"
      sha256 "1de26bb82ecd8e9d1e5a7ef44d325eb57b7877320ce6bfdfab45c9754cd7406f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.10.0/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c72541794f82f264e36a7ffc2964d52e9ae5cf6720f03aab64e64de461a9af52"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.10.0/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "66700ea0f29ef5f3378f542f580bcc8e61b3aa6aded4ce30841c95a7599a5d63"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_predicate bin/"revu", :executable?
  end
end
