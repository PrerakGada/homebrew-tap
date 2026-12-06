# frozen_string_literal: true

cask "tapdeck" do
  version "0.2.0"
  sha256 "09bbb9a3637132428c9722a4ecae265f9efbca6893d8f1fd9cad394205ef87fd"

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
