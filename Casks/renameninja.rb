cask "renameninja" do
  version "1.2.1"
  sha256 "dcefbb15869815c7d33694e0db7f92b232eb6b4805dc409c49d1db5c9ffe72fe"

  url "https://loshadki.app/renameninja/releases/RenameNinja-#{version}.app.zip"
  name "RenameNinja"
  desc "File renaming tool made for developers"
  homepage "https://loshadki.app/renameninja/"

  livecheck do
    url "https://loshadki.app/renameninja/releases/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "RenameNinja.app"

  zap trash: [
    "~/Library/Application Support/app.loshadki.RenameNinja",
    "~/Library/Caches/app.loshadki.RenameNinja",
    "~/Library/HTTPStorages/app.loshadki.RenameNinja",
    "~/Library/Preferences/app.loshadki.RenameNinja.plist",
    "~/Library/Saved Application State/app.loshadki.RenameNinja.savedState",
  ]
end
