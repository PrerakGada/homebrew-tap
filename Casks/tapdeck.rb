# frozen_string_literal: true

cask "tapdeck" do
  version "0.1.0"
  sha256 "6339723058c9698d025cba8732be98f9acda73f0b496baf54282209a7979a917"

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
