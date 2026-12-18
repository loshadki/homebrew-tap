cask "smartinbox" do
  version "2.0.2"
  sha256 "123a9191a80092aaa39b17b293aab0c3b40ff4e54f6dcba396c450a478777e02"

  url "https://loshadki.app/smartinbox/releases/SmartInbox%20#{version}.app.zip"
  name "SmartInbox"
  desc "Keeps spam, phishing and cold sales out of your inbox in Mail"
  homepage "https://loshadki.app/smartinbox/"

  livecheck do
    url "https://loshadki.app/smartinbox/releases/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "SmartInbox.app"

  zap trash: [
    "~/Library/Application Scripts/app.loshadki.SmartInbox.MailExtension",
    "~/Library/Caches/app.loshadki.SmartInbox",
    "~/Library/Containers/app.loshadki.SmartInbox.MailExtension",
    "~/Library/Group Containers/4QE86VV38D.app.loshadki.SmartInbox",
    "~/Library/HTTPStorages/app.loshadki.SmartInbox",
    "~/Library/Preferences/app.loshadki.SmartInbox.plist",
    "~/Library/Saved Application State/app.loshadki.SmartInbox.savedState",
  ]
end
