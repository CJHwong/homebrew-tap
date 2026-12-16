class Revu < Formula
  desc "Your GitHub pull requests, reviewed in the terminal"
  homepage "https://cjhwong.github.io/revu/"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.11.0/revu-aarch64-apple-darwin.tar.gz"
      sha256 "fe6fdd62704320b574d0075f8f4b07bb604c8106b7134d47c184ea26b240a728"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.11.0/revu-x86_64-apple-darwin.tar.gz"
      sha256 "27728d5c634eb59ee0b74cf2e341dbc5527fcf533588198b92bc4eb17de24c76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.11.0/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c31a517b68b881d7f6d54b25f80f4250740b8999e6f08f79e5d1f3189b8b5ba9"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.11.0/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dab506eef7559532a6d315bb4a979fad658ca84c7cc90b6f4e98e1f2a8bfe9d9"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_predicate bin/"revu", :executable?
  end
end
