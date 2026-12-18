cask "jumpview" do
  version "1.0.3"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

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
