# frozen_string_literal: true

cask "tapdeck" do
  version "0.2.1"
  sha256 "a9db59caf5f70dfd7c95d36f71ad67908ebaf73100f832194315a25296395c95"

  url "https://github.com/PrerakGada/tapdeck-releases/releases/download/v#{version}/Tapdeck-#{version}.dmg"
  name "Tapdeck"
  desc "Programmable MacBook and Magic Trackpad gesture command deck"
  homepage "https://tapdeck.prerakgada.in/"

  livecheck do
    url "https://raw.githubusercontent.com/PrerakGada/tapdeck-releases/main/version.json"
    strategy :json do |json|
      json["homebrewVersion"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tapdeck.app"
  binary "#{appdir}/Tapdeck.app/Contents/Helpers/tapdeck"

  uninstall quit: "com.engaze.tapdeck"

  zap trash: [
    "~/Library/Application Support/Tapdeck",
    "~/Library/Caches/com.engaze.tapdeck",
    "~/Library/HTTPStorages/com.engaze.tapdeck",
    "~/Library/Preferences/com.engaze.tapdeck.plist",
    "~/Library/Saved Application State/com.engaze.tapdeck.savedState",
  ]
end
