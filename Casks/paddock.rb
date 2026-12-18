cask "paddock" do
  version "1.3"
  sha256 "9b8c94d23c7c25985353d9e277ae0c2a92dbd4d657e4daf88d8113116b6dfddb"

  url "https://loshadki.app/paddock/releases/Paddock-#{version}.app.zip"
  name "Paddock"
  desc "System monitor in the menu bar"
  homepage "https://loshadki.app/paddock/"

  livecheck do
    url "https://loshadki.app/paddock/releases/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Paddock.app"

  uninstall quit: "app.loshadki.Paddock"

  # The app registers its root helper with SMAppService. An upgrade keeps it (uninstall's
  # launchctl would run on upgrades too); only a zap removes it.
  zap launchctl: "app.loshadki.Paddock.Helper",
      trash:     [
        "/Library/Application Support/app.loshadki.Paddock.Helper",
        "~/Library/Application Scripts/app.loshadki.Paddock.Widgets",
        "~/Library/Application Support/Paddock",
        "~/Library/Caches/app.loshadki.Paddock",
        "~/Library/Containers/app.loshadki.Paddock.Widgets",
        "~/Library/Group Containers/4QE86VV38D.app.loshadki.Paddock",
        "~/Library/HTTPStorages/app.loshadki.Paddock",
        "~/Library/Preferences/app.loshadki.Paddock.plist",
      ]
end
