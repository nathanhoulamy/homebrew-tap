cask "hyssop" do
  version "0.1.2"
  sha256 "4c7d7ac858b97faa6d4b8cebf563fd89d72d5e3ff6f7a603153a52c640abd908"

  url "https://github.com/nathanhoulamy/hyssop/releases/download/v#{version}/Hyssop-#{version}.dmg"
  name "Hyssop"
  desc "Keyboard-driven PDF reader with Vim motions"
  homepage "https://github.com/nathanhoulamy/hyssop"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Hyssop.app"
  binary "#{appdir}/Hyssop.app/Contents/MacOS/hyssop"

  zap trash: [
    "~/.config/hyssop",
    "~/Library/Preferences/org.hyssop.Hyssop.plist",
  ]

  caveats <<~EOS
    One more step: Hyssop isn't notarized by Apple, so macOS blocks it the first time.
      1. Open Hyssop and close the warning.
      2. Go to System Settings > Privacy & Security and click "Open Anyway".
    You may have to do this again after an update.
  EOS
end
