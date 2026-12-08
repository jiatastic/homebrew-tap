cask "heycanvas" do
  version "0.1.2"
  sha256 "59a0a7a04c847b5f6c1d5fbe735e25da042e5605e41ebb8ead444f65e3617014"

  url "https://github.com/jiatastic/heycanvas/releases/download/v#{version}/heycanvas.dmg"
  name "heycanvas"
  desc "Screen pen, infinite board, and presenter toolkit"
  homepage "https://github.com/jiatastic/heycanvas"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "heycanvas.app"

  zap trash: [
    "~/Library/Application Support/heycanvas",
    "~/Library/Logs/heycanvas.log",
    "~/Library/Preferences/local.canvas.app.plist",
  ]

  caveats <<~EOS
    Wake heycanvas anywhere with Double-tap ⌥ (Option) or ⌥D.
    Grant Screen Recording permission on first launch for freeze-to-board,
    PNG export, and the 60fps zoom loupe.

    If macOS warns about an unidentified developer, install with --no-quarantine
    or run once: xattr -cr /Applications/heycanvas.app
  EOS
end
