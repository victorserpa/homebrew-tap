cask "notchwake" do
  version "1.4.12"
  sha256 "1f2dd0ca0a838bbda6dac16e7edcbe5fe154669c685058f78768bcca1d5e5433"

  url "https://notchwake.com/downloads/Notchwake-#{version}.dmg"
  name "Notchwake"
  desc "Notch island for Claude Code, Codex and Gemini sessions, music, calendar and files"
  homepage "https://notchwake.com/"

  livecheck do
    url "https://notchwake.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Notchwake.app"

  zap trash: [
    "~/Library/Application Support/Notchwake",
    "~/Library/Caches/com.smk.notchwake",
    "~/Library/HTTPStorages/com.smk.notchwake",
    "~/Library/Preferences/com.smk.notchwake.plist",
  ]
end
