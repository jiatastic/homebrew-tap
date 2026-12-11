cask "heycanvas" do
  version "0.1.3"
  sha256 "fe6fdc3efeed89d0e852c44b9c282f6c65af11fd4041b3ac281639a874f80b84"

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
