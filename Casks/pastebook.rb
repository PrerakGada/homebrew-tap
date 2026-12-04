# frozen_string_literal: true

cask "pastebook" do
  version "0.1.3"
  sha256 "8545de7034574c318edb09bdd2e934d2a216bfd6b7514eaf728ed6ffc2fcae9b"

  url "https://github.com/PrerakGada/pastebook-releases/releases/download/v#{version}/Pastebook-#{version}.zip"
  name "Pastebook"
  desc "Clipboard history with pinboards and an encrypted vault"
  homepage "https://pastebook.prerakgada.in/"

  # The alpha ships as a GitHub pre-release, which :github_latest skips; read the manifest the releases repository
  # carries instead (as MenuSprite does).
  livecheck do
    url "https://raw.githubusercontent.com/PrerakGada/pastebook-releases/main/version.json"
    strategy :json do |json|
      json["homebrewVersion"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  # A symbol means "this release or newer" (macOS 26 Tahoe and later).
  depends_on macos: :tahoe

  app "Pastebook.app"
  binary "#{appdir}/Pastebook.app/Contents/Helpers/pastebook"

  uninstall quit: "com.engaze.pastebook"

  # Pastebook's own files only. The iCloud Drive sync folder is left alone on purpose: deleting it would delete the
  # history on every other Mac that syncs through it.
  zap trash: [
    "~/Library/Application Support/Pastebook",
    "~/Library/Caches/com.engaze.pastebook",
    "~/Library/HTTPStorages/com.engaze.pastebook",
    "~/Library/Preferences/com.engaze.pastebook.plist",
    "~/Library/Saved Application State/com.engaze.pastebook.savedState",
  ]
end
