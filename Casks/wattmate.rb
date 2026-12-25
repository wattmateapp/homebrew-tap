cask "wattmate" do
  version "1.9"
  sha256 "2afdd3fd0e088d96e507d7bc3d858779235b5df3e3a098cd2e90b09215b71e03"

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
