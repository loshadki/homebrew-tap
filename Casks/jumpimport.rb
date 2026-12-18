cask "jumpimport" do
  version "1.3.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://loshadki.app/jumpimport/releases/JumpImport-#{version}.app.zip"
  name "JumpImport"
  desc "Imports skydiving videos from SD cards"
  homepage "https://loshadki.app/jumpimport/"

  livecheck do
    url "https://loshadki.app/jumpimport/releases/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "JumpImport.app"

  zap trash: [
    "~/Library/Application Support/app.loshadki.JumpImport",
    "~/Library/Caches/app.loshadki.JumpImport",
    "~/Library/HTTPStorages/app.loshadki.JumpImport",
    "~/Library/Preferences/app.loshadki.JumpImport.plist",
    "~/Library/Saved Application State/app.loshadki.JumpImport.savedState",
  ]
end
