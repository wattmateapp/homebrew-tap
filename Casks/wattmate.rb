cask "wattmate" do
  version "1.9"
  sha256 "2aeb189388425850278c7c25f2345c7a2b9a8b5aad004d66a27799c892f18037"

  url "https://wattmateapp.com/download/WattMate-#{version}.dmg"
  name "WattMate"
  desc "Activity and battery monitor, in plain words"
  homepage "https://wattmateapp.com/"

  livecheck do
    url "https://wattmateapp.com/appcast.xml"
    # The appcast carries both the build number (sparkle:version) and the version
    # (shortVersionString); without this line livecheck prints "1.7 ==> 1.7,16"
    # and reports the cask as outdated on every run.
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "WattMate.app"

  zap trash: [
    "~/Library/Application Support/WattMate",
    "~/Library/Caches/com.wattmate.app",
    "~/Library/HTTPStorages/com.wattmate.app",
    "~/Library/Preferences/com.wattmate.app.plist",
  ]
end
