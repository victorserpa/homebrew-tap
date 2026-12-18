cask "notchwake" do
  version "1.4.11"
  sha256 "1dd80589782b3d8bcf2e6bb5216b339c0ae627f0d25a8da2eba50f13063373a8"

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
