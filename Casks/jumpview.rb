cask "jumpview" do
  version "1.0.3"
  sha256 "49953cee844b9a534d4498f653b7679f71b46708b9eb3c8ea9a167d97001df19"

  url "https://loshadki.app/jumpview/releases/JumpView-#{version}.app.zip"
  name "JumpView"
  desc "Analyze skydiving GPS tracks from FlySight and DeepAndSteep Insight devices"
  homepage "https://loshadki.app/jumpview/"

  livecheck do
    url "https://loshadki.app/jumpview/releases/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "JumpView.app"

  zap trash: [
    "~/Library/Application Scripts/app.loshadki.JumpView",
    "~/Library/Containers/app.loshadki.JumpView",
  ]
end
