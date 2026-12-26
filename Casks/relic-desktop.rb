# typed: false
# frozen_string_literal: true

# This cask is maintained in heycupola/homebrew-tap.
# The desktop release workflow copies this file to Casks/relic-desktop.rb
# with the released version and SHA-256 filled in.

cask "relic-desktop" do
  version "0.1.2"
  sha256 "fba17e7d85a950945b013dbe22ea16b23da75f4e8f63fe8a70be46d87ad5f152"

  url "https://github.com/heycupola/relic/releases/download/desktop-v#{version}/Relic-Desktop-#{version}.zip"
  name "Relic Desktop"
  desc "Menu bar and command palette client for Relic's encrypted vault"
  homepage "https://withrelic.com"

  livecheck do
    url "https://raw.githubusercontent.com/heycupola/relic/desktop-appcast/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Relic Desktop.app"

  uninstall quit: "com.relic.desktop"

  zap trash: [
    "~/Library/Caches/com.relic.desktop",
    "~/Library/HTTPStorages/com.relic.desktop",
    "~/Library/Preferences/com.relic.desktop.plist",
    "~/Library/Saved Application State/com.relic.desktop.savedState",
  ]
end
