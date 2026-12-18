cask "paddock" do
  version "1.2"
  sha256 "2b2f5efdc85d13cdfa6392a7f90aeab863c550f0e6c0301bf9ae1df4142d9b7b"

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
