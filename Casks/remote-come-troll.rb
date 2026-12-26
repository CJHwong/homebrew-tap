cask "remote-come-troll" do
  version "0.11.0"
  sha256 "a0fcea3b3fed6ce7e8b35ef5213d43fc7e1eb0763e28900961b98a3308976c9b"

  url "https://github.com/CJHwong/homebrew-tap/releases/download/remote-come-troll-v#{version}/remote-come-troll-#{version}-macos-universal.dmg"
  name "Remote Come Troll"
  desc "See which Claude Code and Codex sessions need you across machines"
  homepage "https://github.com/CJHwong/remote-come-troll"

  depends_on macos: :sonoma

  app "Remote Come Troll.app"
  # The helper is the same program signed for standalone use, so setup deploys
  # a copy that does not reference the bundle's Info.plist.
  binary "#{appdir}/Remote Come Troll.app/Contents/Helpers/rc-troll-deploy",
         target: "rc-troll"

  # A release can be signed without notarization, so Gatekeeper can refuse the
  # app while it carries the download mark. Installing from this tap is the
  # trust decision.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Remote Come Troll.app"],
        writable_paths: ["Remote Come Troll.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/.config/rc-troll",
    "~/.config/remote-come-troll",
    "~/.local/state/rc-troll",
    "~/.local/state/rc-troll-tmux",
  ]
end
