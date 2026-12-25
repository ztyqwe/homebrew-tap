cask "more-docks" do
  version "1.3.11,219"
  sha256 "bdb599d13902213b3b1938488f627881b42bf50b8d519f1a1850d4489157e7db"

  url "https://moredocks.kitpear.com/download/MoreDocks-#{version.csv.first}-#{version.csv.second}-arm64.zip"
  name "More Docks"
  desc "Real Dock on every display"
  homepage "https://moredocks.kitpear.com/"

  livecheck do
    url "https://moredocks.kitpear.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "More Docks.app"

  uninstall quit: "app.moredocks.mac"

  # Same list as "Uninstall More Docks…" in the app. License and trial records
  # are kept, and so is the record used to give the macOS Dock back.
  zap trash: [
        "~/Library/Application Support/app.moredocks.mac",
        "~/Library/Application Support/MoreDocks/Backups",
        "~/Library/Application Support/MoreDocks/config.json",
        "~/Library/Application Support/MoreDocks/config.json.previous",
        "~/Library/Application Support/MoreDocks/Diagnostics",
        "~/Library/Application Support/MoreDocks/trial-prompts.json",
        "~/Library/Application Support/MoreDocks/trial-usage.json",
        "~/Library/Caches/app.moredocks.mac",
        "~/Library/HTTPStorages/app.moredocks.mac",
        "~/Library/HTTPStorages/app.moredocks.mac.binarycookies",
        "~/Library/Preferences/app.moredocks.mac.plist",
      ],
      rmdir: "~/Library/Application Support/MoreDocks"

  caveats <<~EOS
    More Docks needs macOS 14.4 or later.

    Paid app: 10-day free trial, then $14.99 once for up to 3 Macs.

    Before uninstalling, choose "Show the macOS Dock" from the menu bar icon
    if you had hidden it. If the Dock does not come back:
      https://moredocks.kitpear.com/restore-dock.html
  EOS
end
