cask "hushfall" do
  version "1.0.0"
  sha256 "379652aca52a18e5e9b1673d877398c5b7637b244ca133b384e3e9f02d48429d"

  url "https://github.com/Ansh-Saraswat-PC/hushfall/releases/download/v#{version}/Hushfall.dmg"
  name "Hushfall"
  desc "Native Metal winter snow physics and cozy desktop toys for macOS"
  homepage "https://github.com/Ansh-Saraswat-PC/hushfall"

  depends_on macos: ">= :sonoma"

  app "Hushfall.app"

  caveats <<~EOS
    Hushfall is ad-hoc signed without an Apple Developer ID.
    If macOS blocks the app on first launch, run:
      xattr -cr /Applications/Hushfall.app
  EOS

  zap trash: [
    "~/Library/Preferences/com.hushfall.app.plist",
    "~/Library/Preferences/com.snowdrift.app.plist",
  ]
end
