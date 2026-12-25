class Revu < Formula
  desc "Your GitHub pull requests, reviewed in the terminal"
  homepage "https://cjhwong.github.io/revu/"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.12.0/revu-aarch64-apple-darwin.tar.gz"
      sha256 "e54ab6669aa1220c3f28b95998490feef10b5d753b19dcd913a49744368cc10b"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.12.0/revu-x86_64-apple-darwin.tar.gz"
      sha256 "546c245d4f01880e6eaba1055695a9ee1abc9cf74aabb1407e1e69c822e23889"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CJHwong/revu/releases/download/v0.12.0/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "90660a627113cd7d41230d639bf60172f63ffeed86d17e5f29e62ad092b475c5"
    end
    on_intel do
      url "https://github.com/CJHwong/revu/releases/download/v0.12.0/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb2998150041cd96292ede7a818fa87ac9d3430cb7ee997f3352721cfe63c7d8"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_predicate bin/"revu", :executable?
  end
end
