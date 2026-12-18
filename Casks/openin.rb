cask "openin" do
  version "4.5.3"
  sha256 "4d2c2e3ed18ca256b4db505ee23496fe62275c689bf14e331bb7e6c45196ccc4"

  url "https://loshadki.app/openin4/releases/OpenIn-#{version}.app.zip"
  name "OpenIn"
  desc "Route links, emails, and files to your preferred apps"
  homepage "https://loshadki.app/openin4/"

  livecheck do
    url "https://loshadki.app/openin4/releases/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "OpenIn.app"

  uninstall quit: "app.loshadki.OpenIn"

  zap trash: [
    "~/Library/Application Scripts/4QE86VV38D.app.loshadki.OpenIn",
    "~/Library/Application Scripts/app.loshadki.OpenIn.*",
    "~/Library/Application Scripts/app.loshadki.OpenInBrowserNativeMessage",
    "~/Library/Application Scripts/app.loshadki.OpenInJSExecutor",
    "~/Library/Application Support/OpenIn",
    "~/Library/Caches/app.loshadki.OpenIn",
    "~/Library/Containers/app.loshadki.OpenIn.*",
    "~/Library/Containers/app.loshadki.OpenInBrowserNativeMessage",
    "~/Library/Containers/app.loshadki.OpenInJSExecutor",
    "~/Library/Group Containers/4QE86VV38D.app.loshadki.OpenIn",
    "~/Library/HTTPStorages/app.loshadki.OpenIn",
    "~/Library/Preferences/app.loshadki.OpenIn.plist",
  ]
end
