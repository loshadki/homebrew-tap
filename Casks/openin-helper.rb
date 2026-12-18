cask "openin-helper" do
  version "4.5.3"
  sha256 "a056f124578ad70eb431a74ead10c3e21af44fc6b255f27c8f971f4a3f4482e0"

  url "https://loshadki.app/openin-helper4/releases/OpenIn%20Helper%20#{version}.zip"
  name "OpenIn Helper"
  desc "Companion utility for advanced OpenIn features"
  homepage "https://loshadki.app/openin-helper4/"

  livecheck do
    url "https://loshadki.app/openin-helper4/releases/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "OpenIn Helper.app"

  uninstall quit: "app.loshadki.OpenIn.Helper"

  # The group container is OpenIn's too: zapping openin removes it.
  zap trash: [
    "~/Library/Caches/app.loshadki.OpenIn.Helper",
    "~/Library/HTTPStorages/app.loshadki.OpenIn.Helper",
    "~/Library/Preferences/app.loshadki.OpenIn.Helper.plist",
  ]
end
