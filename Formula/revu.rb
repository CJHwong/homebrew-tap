class Revu < Formula
  desc "Your GitHub pull requests, reviewed in the terminal"
  homepage "https://cjhwong.github.io/revu/"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.12.1/revu-aarch64-apple-darwin.tar.gz"
      sha256 "244c703f18847dc0c3ebec89de92eabdddc675004dc6429b48f8ba979149f498"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.12.1/revu-x86_64-apple-darwin.tar.gz"
      sha256 "7f3b0b91024b3682fe4d1f1637f3d4c1c1f6c5188f7ac22e4f10dd48324a1095"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.12.1/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cebe1b167b35c7aa6a88634868cd98db491a888868cd27e341492ebda399a847"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.12.1/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2450bd0f0510e7ddf38de3afa1c7878687896fbf57fb48fdfc854cfbefe67139"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_predicate bin/"revu", :executable?
  end
end
