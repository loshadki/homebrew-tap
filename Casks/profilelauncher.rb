cask "profilelauncher" do
  version "2.0.3"
  sha256 "1384496b0a06db3538b2114b3dfb9d868f06a01600d4801e151f28e332f6edf2"

  url "https://loshadki.app/profilelauncher/releases/ProfileLauncher%20#{version}.app.zip"
  name "ProfileLauncher"
  desc "Open any browser profile from the menu bar"
  homepage "https://loshadki.app/profilelauncher/"

  livecheck do
    url "https://loshadki.app/profilelauncher/releases/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "ProfileLauncher.app"

  uninstall quit: "app.loshadki.ProfileLauncher"

  # Launchers made with it are saved wherever the person chose, so they aren't listed here.
  zap trash: [
    "~/Library/Application Support/app.loshadki.ProfileLauncher",
    "~/Library/Caches/app.loshadki.ProfileLauncher",
    "~/Library/HTTPStorages/app.loshadki.ProfileLauncher",
    "~/Library/Preferences/app.loshadki.ProfileLauncher.plist",
  ]
end
