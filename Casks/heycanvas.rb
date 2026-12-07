cask "heycanvas" do
  version "0.1.1"
  sha256 "970d66dc560b03970ea9f7e7d478797c672b6d3f37250faf146ec953651d877b"

  url "https://github.com/jiatastic/heycanvas/releases/download/v#{version}/heycanvas.dmg"
  name "heycanvas"
  desc "Screen pen, scroll-locked annotator, infinite board, and presenter toolkit"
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
    export, 60fps zoom loupe, and scroll tracking.

    If macOS warns about an unidentified developer, install with --no-quarantine
    or run once: xattr -cr /Applications/heycanvas.app
  EOS
end
