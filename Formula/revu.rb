class Revu < Formula
  desc "Your GitHub pull requests, reviewed in the terminal"
  homepage "https://cjhwong.github.io/revu/"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.9.1/revu-aarch64-apple-darwin.tar.gz"
      sha256 "f544f86a174edf3ef7ba06c9720ec41d749212297043d397c3dd0ad534777dec"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.9.1/revu-x86_64-apple-darwin.tar.gz"
      sha256 "37961d31b1f011f63223e25f2901845d37f4bf4ac001274fad1c571a846dd7a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.9.1/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aed2128d32aa17222b4ecd1b29e7b05477cd3a3297d9b3bd64da3a0745a9c424"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.9.1/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9ce9629470d28b3fbae1f8000bb4a01a48c254895c43ebfd9be1f8e5acc9373e"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_predicate bin/"revu", :executable?
  end
end
