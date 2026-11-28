cask "lazy-take-notes" do
  version "0.5.1"
  sha256 "8c07b14074d6b6e66f32906c9f4a0997c40196be54125d07f433b52c3dc23095"

  url "https://github.com/CJHwong/lazy-take-notes/releases/download/v#{version}/Lazy-Take-Notes-arm64-macos.zip"
  name "Lazy Take Notes"
  desc "Takes meeting notes from your mic and system audio"
  homepage "https://github.com/CJHwong/lazy-take-notes"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Lazy Take Notes.app"
  # The app's program runs the command line when it gets arguments.
  binary "#{appdir}/Lazy Take Notes.app/Contents/MacOS/lazy-take-notes"

  # The app has no Developer ID signature, so Gatekeeper refuses it while
  # it carries the download mark that Homebrew adds. Installing from this
  # tap is the trust decision.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Lazy Take Notes.app"],
        writable_paths: ["Lazy Take Notes.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/lazy-take-notes",
    "~/Library/Caches/lazy-take-notes",
  ]
end
