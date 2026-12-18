cask "shellhistory" do
  version "3.2.3"
  sha256 "a80c5ed666f25b4be27f77823d67cd66a4da6e07a371c6160343a70dd2ada96b"

  url "https://loshadki.app/shellhistory/releases/ShellHistory-#{version}.app.zip"
  name "ShellHistory"
  desc "Keep, search and sync your shell history"
  homepage "https://loshadki.app/shellhistory/"

  livecheck do
    url "https://loshadki.app/shellhistory/releases/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "ShellHistory.app"

  uninstall quit: [
    "app.loshadki.ShellHistory",
    "app.loshadki.ShellHistoryBackground",
  ]

  zap trash: [
    "~/Library/Application Scripts/4QE86VV38D.app.loshadki.ShellHistory",
    "~/Library/Application Scripts/app.loshadki.ShellHistory*",
    "~/Library/Containers/app.loshadki.ShellHistory*",
    "~/Library/Group Containers/4QE86VV38D.app.loshadki.ShellHistory",
  ]
end
