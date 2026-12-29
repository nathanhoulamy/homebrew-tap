cask "hyssop" do
  version "0.1.0"
  sha256 "eea4f3f76116cea4448e5eb63a9a7177c36054effa5bd8eef4b742ea498b6d61"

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
