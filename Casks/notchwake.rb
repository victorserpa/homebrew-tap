cask "notchwake" do
  version "1.4.13"
  sha256 "d5824294b632ada83f96af664239d65d4a79327d9ac5d1057c72b22a5e47ae28"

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
