cask "quoll" do
  version "0.5.1"
  sha256 "71d72acf042138a1f0995ca731e19e88f14d3384dba23f61c9ba9b4986f2c51e"

  url "https://github.com/tbelbek/quoll/releases/download/v#{version}/Quoll-#{version}-macos-universal.zip"
  name "Quoll"
  desc "Instant filename search with a global hotkey"
  homepage "https://github.com/tbelbek/quoll"

  depends_on macos: :ventura

  app "Quoll.app"
  binary "#{appdir}/Quoll.app/Contents/MacOS/quoll-cli", target: "quoll"

  zap trash: [
    "~/Library/Application Support/Quoll",
    "~/Library/Preferences/com.quoll.search.plist",
  ]

  caveats <<~EOS
    Quoll is not notarized. If macOS refuses to open it the first time:
      xattr -dr com.apple.quarantine #{appdir}/Quoll.app
    Then grant Full Disk Access (System Settings > Privacy & Security) so the
    first scan does not stop at every protected folder.
  EOS
end
